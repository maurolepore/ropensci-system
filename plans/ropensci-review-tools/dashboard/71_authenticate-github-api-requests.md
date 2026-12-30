---
type: Plan
status: draft
---
# Authenticate GitHub API requests in index.qmd (dashboard #71)

Notes for [ropensci-review-tools/dashboard#71](https://github.com/ropensci-review-tools/dashboard/issues/71) and the PR that fixes it.

## Issue (filed as #71)

**Title:** Authenticate GitHub API requests in index.qmd

**Body:**

```markdown
Relates to:
- https://github.com/ropensci-review-tools/dashboard/issues/25#issuecomment-8158635474

----

The publish workflow sometimes fails with `HTTP 403 Forbidden` because the `last-update` chunk of `quarto/index.qmd` makes unauthenticated calls to the GitHub API, which hit the anonymous rate limit on shared CI runners.
```

## PR draft

**Title:** Authenticate GitHub API requests in index.qmd

**Body:**

```markdown
Closes #71

Routes the two GitHub API requests of the `last-update` chunk through a new `gh_api_request()` helper that sends `GITHUB_TOKEN` (already set for the render step from `secrets.MY_GH_TOKEN`), so the requests get the authenticated rate limit instead of the anonymous one.
```

## Code

Local branch `fix-last-update-auth` in the dashboard clone (not pushed):

| Commit | Change |
| --- | --- |
| `2aeb5f7` | Adds `gh_api_request()` (still unauthenticated) and failing tests. |
| `43fe0e8` | Sends the token when set; tests pass. |

## How to verify before merging

From the clone, on each commit of the branch:

- Tests: `Rscript --no-init-file -e 'library(testthat); source("R/gh-api.R"); test_file("tests/testthat/test-gh-api.R")'` fail on `2aeb5f7`, pass on `43fe0e8`.
- Live: with `GITHUB_TOKEN=$(gh auth token)`, a request built by `gh_api_request()` reports `x-ratelimit-limit` 60 on `2aeb5f7` and 5000 on `43fe0e8`.
- CI wiring: `publish.yaml` runs `R CMD INSTALL .` before the render step (so `dashboard::gh_api_request()` resolves) and sets `GITHUB_TOKEN` on the render step; `httr2` is already in `Imports`.

Verified 2026-12-30 on exported copies of both commits: tests fail 2/pass 2 on `2aeb5f7` and pass 4/4 on `43fe0e8`; live limits 60 and 5000. Next: push the branch to `origin` and open the PR from the draft above.

## Evidence

- Run #1201 attempt 1 (2026-12-26) and run #1205 (2026-12-30) failed at `index.qmd:31-71 [last-update]` with `HTTP 403 Forbidden`, both on `main` at `f62bf82`.
- Related but separate: the re-run failure of #1201 (attempt 2, "differing number of rows") is fixed on branch `fix-last-update-null-fields`, a different ticket.
