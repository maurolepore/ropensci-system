---
type: Concept
status: draft
title: pkgcheck fix propagation - Docker images, CI, and reviewbot
description: How a merged pkgcheck fix reaches (or fails to reach) the GitHub Action and the roreviewapi container, and how to verify the image rebuild.
tags:
  - ropensci
  - software-review
  - pkgcheck
  - pkgcheck-action
  - roreviewapi
  - docker
  - ops
sources:
  - id: pkgcheck-wf
    title: pkgcheck docker image workflow
    resource: ropensci-review-tools/pkgcheck/.github/workflows/docker.yaml
  - id: pkgcheck-dockerfile
    title: pkgcheck base image Dockerfile
    resource: ropensci-review-tools/pkgcheck/Dockerfile
  - id: action-publish
    title: pkgcheck-action Build & Push Docker workflow
    resource: ropensci-review-tools/pkgcheck-action/.github/workflows/publish.yaml
  - id: action-dockerfile
    title: pkgcheck-action Dockerfile
    resource: ropensci-review-tools/pkgcheck-action/Dockerfile
  - id: action-install
    title: pkgcheck-action install.R (installs pkgcheck from GitHub)
    resource: ropensci-review-tools/pkgcheck-action/R/install.R
  - id: action-check
    title: pkgcheck-action check.R (loads pkgcheck, writes summary.md)
    resource: ropensci-review-tools/pkgcheck-action/R/check.R
  - id: api-dockerfile
    title: roreviewapi Dockerfile
    resource: ropensci-review-tools/roreviewapi/Dockerfile
  - id: api-remotes
    title: roreviewapi DESCRIPTION Remotes (pkgcheck)
    resource: ropensci-review-tools/roreviewapi/DESCRIPTION
  - id: api-restart
    title: roreviewapi restart.sh (rebuild cycle)
    resource: ropensci-review-tools/roreviewapi/restart.sh
  - id: admin
    title: roreviewapi admin-setup vignette (deployment, cron, base image)
    resource: ropensci-review-tools/roreviewapi/vignettes/admin-setup.Rmd
  - id: pr472
    title: "pkgcheck PR #472 (fix for writeLines error)"
    resource: https://github.com/ropensci-review-tools/pkgcheck/pull/472
  - id: docker-run
    title: pkgcheck docker workflow dispatch run 2026-12-08
    resource: https://github.com/ropensci-review-tools/pkgcheck/actions/runs/47969729723
  - id: action-run
    title: pkgcheck-action image build run 2026-12-08
    resource: https://github.com/ropensci-review-tools/pkgcheck-action/actions/runs/47972849763
---

## Summary

A fix merged into `pkgcheck` changes the source immediately, but the two consumers that matter operationally — the `pkgcheck` GitHub Action and the reviewbot API — run **Docker images built at particular times**. Until those images are rebuilt and the new tag is pulled, a CI re-run can load the old code and reproduce the bug unchanged. This doc records the image chain, its triggers, and how to verify that a rebuild actually landed.[^pkgcheck-wf][^action-check][^api-dockerfile]

## Details

### The image chain

```mermaid
flowchart TD
  fix["fix merged into pkgcheck main"] --> wf["pkgcheck docker.yaml"]
  wf -->|"manual dispatch, weekly cron, or commit message with docker build"| base["GHCR base image pkgcheck:latest"]
  base -->|"FROM in action Dockerfile"| action["pkgcheck-action image: installs pkgcheck from main at build time"]
  base -->|"FROM in api Dockerfile"| api["roreviewapi image on droplet: installs roreviewapi and its pkgcheck Remote at build time"]
  action --> ci["GitHub Actions pkgcheck job"]
  api --> bot["reviewbot.ropensci.org"]
```

The base image is built from `pkgcheck/Dockerfile`: it supplies system libraries and a selection of R packages installed with `install2.r`, but does **not** install the `pkgcheck` R package itself.[^pkgcheck-dockerfile] Refreshing that layer alone therefore does not deliver a source fix.

The action image starts `FROM` the base and installs `github::ropensci-review-tools/pkgcheck` during its own build.[^action-dockerfile][^action-install] `check.R` calls `library(pkgcheck)` before it installs the local checkout and never restarts R, so the version baked into the image is the one that services `checks_to_markdown()` — the local install only helps when both copies carry the fix.[^action-check]

The reviewbot image also starts `FROM` the base, then installs `ropensci-review-tools/roreviewapi`; its `DESCRIPTION` lists `ropensci-review-tools/pkgcheck` under `Remotes`, so that image build decides which pkgcheck the running API uses.[^api-dockerfile][^api-remotes]

### What triggers a rebuild

- `pkgcheck/.github/workflows/docker.yaml` runs on push, pull request, a weekly cron and `workflow_dispatch`, but the build job is gated: a push only builds when a commit message contains `docker build`. On success its final step dispatches `pkgcheck-action/.github/workflows/publish.yaml` on that repo's `main`.[^pkgcheck-wf]
- `pkgcheck-action/publish.yaml` runs on `workflow_dispatch`, on pushes to `main` that touch the `Dockerfile` or any `**.R`, and on pull requests; only non-PR runs actually push an image.[^action-publish]
- On the droplet, root's crontab entry `0 0 * * 2 /bin/bash /home/shared/roreviewapi/restart.sh` runs at 00:00 Tuesday in the host's UTC. `restart.sh` pulls the repo, stops containers, prunes old images, rebuilds with `--no-cache`, and starts them again.[^api-restart][^admin]

### Worked example: PR #472 (2026-12-08)

PR #472 fixed the type instability that made `checks_to_markdown()` return a list when CI passed, so `writeLines()` failed with `can only write character objects`.[^pr472] The merge landed at 01:28 UTC, after both weekly image builds had run.[^docker-run][^action-run]

A CI re-run started at 02:43 UTC pulled the previous action image digest and failed with the identical error. The new action image installed the fixed commit and was pushed at 03:02 UTC; only re-runs after that point could pass.[^docker-run][^action-run] The droplet's Tuesday 00:00 UTC rebuild had likewise predated the merge, so applying the fix there meant running `restart.sh` by hand.[^admin]

### Verify before re-running

| Check | How | What it means |
| --- | --- | --- |
| Workflow finished | `gh run watch <run-id> -R ropensci-review-tools/pkgcheck-action --exit-status` | Wait for the image build, not just its start. Get the ID with `gh run list -R ropensci-review-tools/pkgcheck-action --workflow "Build & Push Docker"`. |
| Registry digest | `docker buildx imagetools inspect ghcr.io/ropensci-review-tools/pkgcheck-action:latest` | Compare the Digest line with the digest in that workflow's log; equal means the push landed. |
| Fixed commit baked in | search the build log for `Installed pkgcheck ... @<sha>` | Confirm the image contains the commit that fixed the bug. |
| Fresh run | check the run's `createdAt` against the merge time | A re-run started before the push still uses the old image. |
| Reviewbot rebuilt | `sudo bash restart.sh` on the droplet, then `docker compose ps` and `curl .../mean` | The API picks up `pkgcheck@main` only when its own image is rebuilt. |

## Related

- [pkgcheck suite](./pkgcheck-suite.md) — the packages and where they run.
- [roreviewapi](./roreviewapi.md) — the API whose container hosts pkgcheck.

[^pkgcheck-wf]: Source `pkgcheck-wf` - see frontmatter `sources`.
[^pkgcheck-dockerfile]: Source `pkgcheck-dockerfile` - see frontmatter `sources`.
[^action-publish]: Source `action-publish` - see frontmatter `sources`.
[^action-dockerfile]: Source `action-dockerfile` - see frontmatter `sources`.
[^action-install]: Source `action-install` - see frontmatter `sources`.
[^action-check]: Source `action-check` - see frontmatter `sources`.
[^api-dockerfile]: Source `api-dockerfile` - see frontmatter `sources`.
[^api-remotes]: Source `api-remotes` - see frontmatter `sources`.
[^api-restart]: Source `api-restart` - see frontmatter `sources`.
[^admin]: Source `admin` - see frontmatter `sources`.
[^pr472]: Source `pr472` - see frontmatter `sources`.
[^docker-run]: Source `docker-run` - see frontmatter `sources`.
[^action-run]: Source `action-run` - see frontmatter `sources`.
