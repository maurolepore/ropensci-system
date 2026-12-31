---
okf_version: "0.2"
---

# Knowledge base

Knowledge base for all things [rOpenSci](https://ropensci.org/), particularly the [software peer-review](https://ropensci.org/software-review/) program and its infrastructure.

## Software peer-review infrastructure

- [Software peer-review infrastructure architecture](./concepts/software-peer-review-architecture.md) - the system overview (start here)
- [buffy](./concepts/buffy.md) - the chat-ops bot on Heroku
- [roreviewapi](./concepts/roreviewapi.md) - the plumber API at reviewbot.ropensci.org
- [pkgcheck suite](./concepts/pkgcheck-suite.md) - automated check machinery
- [pkgcheck fix propagation](./concepts/pkgcheck-image-pipeline.md) - how a merged fix reaches CI and reviewbot through Docker image rebuilds
- [software-review repository](./concepts/software-review-repo.md) - the venue where reviews happen
- [statistical-software-review](./concepts/statistical-software-review.md) - the legacy sandbox for testing editorial tooling
- [bot accounts](./concepts/bot-accounts.md) - ropensci-review-bot vs ropenscibot
- [Badges service](./concepts/badges-service.md) - review-status SVG badges
- [Review dashboard](./concepts/review-dashboard.md) - dashboard.ropensci.org

## Personal ops tooling

- [Personal ops tooling (ro-*)](./concepts/personal-ops-tooling.md) - maurolepore's personal CLI tools for the review infrastructure, hosted in this repo's `tools/` directory; includes self-contained scripts that print prompt text and checklists, e.g. `ro-checklist-rotate-gh-pat-in-server` for rotating the review bot's GitHub PAT, `ro-learn-checklist-for-any-role` for generating a role-specific action checklist from a dev-guide URL, and `ro-learn-estimate-stats-compliance` for estimating whether a package is likely to meet rOpenSci's statistical-software standards, plus one-line URL openers such as `ro-open-dashboard` for the [review dashboard](./concepts/review-dashboard.md), and utilities such as `ro-vim` for opening a command's source in vim; the `ro-pattern-*` scripts print ready-to-paste comments for recurring situations such as a large backlog, a large codebase, goodpractice findings, a package in general good shape, a one-line thanks for sharing, an editor-checks intro, a request to explain how a submission fits a package category, or a pointer to the `run-srr-compliance` skill; every script answers `-h` / `--help` with usage and an example

## Conventions

- [Getting started](./concepts/getting-started.md) - purpose and conventions.
- [Codebase wiki setup](./concepts/codebase-wiki-setup.md) - two-layer model: this curated KB points down to per-repo OK codebase wikis; recipe for adding one to a clone.
- Implementation plans live in `plans/<owner>/<repo>/` - **the per-ticket store** (no separate `tickets/` tree; all notes/decisions/drafts for a ticket live in its single plan file). One plan per unit of work (a GitHub issue or PR), path mirroring the repo where the work happens; see [AGENTS.md](./AGENTS.md#layout) for the conventions and `plans/maurolepore/ropensci-system/2026-10-22-ropensci-kb-bootstrap.md` for an example. Issue/PR plans MUST be named `<number>_<slug>.md` using the GitHub issue/PR number as the prefix, so the numeric prefix is a recoverable `gh` handle; repo-wide plans use `YYYY-MM-DD-<topic>.md`. They are committed working documents outside OK scope (`.okignore`), edited with native tools, and not curated concepts.
- Cloned GitHub repositories live under `<org>/<repo>/` (e.g. `ropensci-org/buffy`); they are reference material excluded from the knowledge graph via `.okignore`, and concept docs cite them as sources. See the [architecture concept](./concepts/software-peer-review-architecture.md) for how they fit together.
