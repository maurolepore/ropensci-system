---
description: maurolepore's personal command-line tooling for working with rOpenSci's software-review infrastructure - shell aliases and helper scripts hosted in this KB's tools/ directory. Not official rOpenSci infrastructure.
sources:
  - id: aliases
    title: tools/aliases.zsh (this repo)
    resource: /Users/maurolepore/git/ropensci-system/tools/aliases.zsh
  - id: ro-script
    title: tools/bin/ro
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro
  - id: bot-commands-script
    title: tools/bin/ro-bot-commands
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-bot-commands
  - id: zshrc
    title: dotfiles zshrc (PATH + sourcing)
    resource: /Users/maurolepore/git/dotfiles/zshrc
  - id: project-script
    title: tools/bin/ro-project-item-add
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-project-item-add
  - id: project-delete-script
    title: tools/bin/ro-project-item-delete
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-project-item-delete
  - id: project-sync-script
    title: tools/bin/ro-project-sync
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-project-sync
  - id: alert-script
    title: ro-bot-alert-if-down script
    resource: /Users/maurolepore/git/bin/ro-bot-alert-if-down
  - id: jobs-script
    title: tools/bin/ro-jobs
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-jobs
  - id: editors-airtable-script
    title: tools/bin/ro-editors-airtable
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-editors-airtable
  - id: commits-monthly-script
    title: tools/bin/ro-commits-monthly
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-commits-monthly
  - id: copy-out-script
    title: tools/bin/ro-copy-out
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-copy-out
  - id: server-check-script
    title: tools/bin/ro-server-check-gh-pat
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-server-check-gh-pat
  - id: copy-script
    title: tools/bin/ro-server-copy
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-server-copy
  - id: copy-check-script
    title: tools/bin/ro-server-copy-check-gh-pat
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-server-copy-check-gh-pat
  - id: pull-env-script
    title: tools/bin/ro-server-pull-env-to-tmp
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-server-pull-env-to-tmp
  - id: summarize-thread-template
    title: tools/bin/ro-learn-summarize-thread
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-learn-summarize-thread
  - id: pre-submission-conversion-template
    title: tools/bin/ro-learn-full-to-pre-submission-conversion
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-learn-full-to-pre-submission-conversion
  - id: checklist-onboard-editor-template
    title: tools/bin/ro-checklist-onboard-editor
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-checklist-onboard-editor
  - id: checklist-offboard-editor-template
    title: tools/bin/ro-checklist-offboard-editor
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-checklist-offboard-editor
  - id: checklist-editor-template
    title: tools/bin/ro-checklist-editor
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-checklist-editor
  - id: checklist-blog-new-editor-template
    title: tools/bin/ro-checklist-blog-new-editor
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-checklist-blog-new-editor
  - id: checklist-rotate-gh-pat-in-server-template
    title: tools/bin/ro-checklist-rotate-gh-pat-in-server
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-checklist-rotate-gh-pat-in-server
  - id: checklist-workday-script
    title: tools/bin/ro-checklist-workday
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-checklist-workday
  - id: pattern-stats-template
    title: tools/bin/ro-pattern-stats-need-pre-submission
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-stats-need-pre-submission
  - id: pattern-editor-checks-intro-template
    title: tools/bin/ro-pattern-editor-checks-intro
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-editor-checks-intro
  - id: pattern-short-history-template
    title: tools/bin/ro-pattern-short-history
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-short-history
  - id: pattern-repo-stability-template
    title: tools/bin/ro-pattern-repo-stability
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-repo-stability
  - id: pattern-large-backlog-template
    title: tools/bin/ro-pattern-large-backlog
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-large-backlog
  - id: pattern-large-repo-template
    title: tools/bin/ro-pattern-large-repo
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-large-repo
  - id: pattern-large-codebase-template
    title: tools/bin/ro-pattern-large-codebase
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-large-codebase
  - id: pattern-see-goodpractice-template
    title: tools/bin/ro-pattern-see-goodpractice
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-see-goodpractice
  - id: pattern-address-goodpractice-template
    title: tools/bin/ro-pattern-address-goodpractice
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-address-goodpractice
  - id: pattern-pkgcheck-summary-looks-bad-template
    title: tools/bin/ro-pattern-pkgcheck-summary-looks-bad
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-pkgcheck-summary-looks-bad
  - id: pattern-pkgcheck-summary-looks-good-template
    title: tools/bin/ro-pattern-pkgcheck-summary-looks-good
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-pkgcheck-summary-looks-good
  - id: pattern-use-pkgdown-github-pages-template
    title: tools/bin/ro-pattern-use-pkgdown-github-pages
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-use-pkgdown-github-pages
  - id: pattern-thanks-for-sharing-template
    title: tools/bin/ro-pattern-thanks-for-sharing
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-thanks-for-sharing
  - id: learn-checklist-for-any-role-template
    title: tools/bin/ro-learn-checklist-for-any-role
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-learn-checklist-for-any-role
  - id: estimate-stats-compliance-template
    title: tools/bin/ro-learn-estimate-stats-compliance
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-learn-estimate-stats-compliance
  - id: pattern-estimate-stats-compliance-template
    title: tools/bin/ro-pattern-estimate-stats-compliance
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-estimate-stats-compliance
  - id: new-script
    title: tools/bin/ro-new
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-new
  - id: web-preview-script
    title: tools/bin/ro-web-preview-pr
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-web-preview-pr
  - id: checklist-update-pkgcheck-users-template
    title: tools/bin/ro-checklist-update-pkgcheck-users
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-checklist-update-pkgcheck-users
  - id: find-on-cran-script
    title: tools/bin/ro-find-on-cran
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-find-on-cran
  - id: learn-pause-system-template
    title: tools/bin/ro-learn-pause-system
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-learn-pause-system
  - id: pattern-hold-template
    title: tools/bin/ro-pattern-hold
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-hold
  - id: pattern-on-cran-template
    title: tools/bin/ro-pattern-on-cran
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-on-cran
  - id: pattern-see-pkgmatch-template
    title: tools/bin/ro-pattern-see-pkgmatch
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-see-pkgmatch
  - id: pattern-seems-in-scope-template
    title: tools/bin/ro-pattern-seems-in-scope
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-seems-in-scope
  - id: pkgcheck-run-script
    title: tools/bin/ro-pkgcheck-run
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pkgcheck-run
  - id: wiki-setup-script
    title: tools/bin/ro-wiki-setup
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-wiki-setup
  - id: open-dashboard-script
    title: tools/bin/ro-open-dashboard
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-open-dashboard
  - id: pattern-explain-category-template
    title: tools/bin/ro-pattern-explain-category
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-explain-category
  - id: vim-script
    title: tools/bin/ro-vim
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-vim
  - id: learn-polish-and-update-commands-template
    title: tools/bin/ro-learn-polish-and-update-commands
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-learn-polish-and-update-commands
  - id: learn-review-template
    title: tools/bin/ro-learn-review
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-learn-review
  - id: pattern-invite-full-submission-template
    title: tools/bin/ro-pattern-invite-full-submission
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-invite-full-submission
  - id: pattern-inform-change-to-pre-submission-template
    title: tools/bin/ro-pattern-inform-change-to-pre-submission
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-inform-change-to-pre-submission
  - id: pattern-eic-intro-template
    title: tools/bin/ro-pattern-eic-intro
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-eic-intro
  - id: pattern-break-template
    title: tools/bin/ro-pattern-break
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-pattern-break
  - id: buffy-trunk-script
    title: tools/bin/buffy-trunk
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/buffy-trunk
  - id: vampire-readme
    title: script/vampire README (ropensci-org/buffy clone)
    resource: /Users/maurolepore/git/ropensci-system/ropensci-org/buffy/script/vampire/README.md
  - id: dashboard-rerun-failed-workflow-script
    title: tools/bin/ro-dashboard-rerun-failed-workflow
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-dashboard-rerun-failed-workflow
  - id: learn-writing-template
    title: tools/bin/ro-learn-writing
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-learn-writing
  - id: learn-draft-issue-template
    title: tools/bin/ro-learn-draft-issue
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-learn-draft-issue
  - id: learn-proofreading-template
    title: tools/bin/ro-learn-proofreading
    resource: /Users/maurolepore/git/ropensci-system/tools/bin/ro-learn-proofreading
title: Personal ops tooling (ro-*)
status: draft
tags:
  - ropensci
  - software-review
  - personal
  - unofficial
  - ops
  - cli
type: Concept
---

## Summary

maurolepore's personal tools. They are not part of official rOpenSci infrastructure; for the official system see [Software peer-review infrastructure architecture](./software-peer-review-architecture.md). Use `which <name>` to locate a tool[^zshrc]. Every script in `tools/bin/` accepts `-h` / `--help`, which prints its purpose, `Usage:`, and a concrete example, then exits before doing any work[^ro-script].

## Tools

| Tool | Type | Description |
| --- | --- | --- |
| `buffy-build-site` | alias[^aliases] | Build the pkgdown site for `script/vampire` in the buffy clone with `pkgdown::build_site("script/vampire")`, then open it locally with `buffy-site`. |
| `buffy-pr` | alias[^aliases] | Create a GitHub pull request against the `ropensci` branch with `gh pr create -B ropensci`. |
| `buffy-site` | alias[^aliases] | Open the local `script/vampire/docs/index.html` pkgdown site in the default browser. |
| `buffy-test-pre-submission` | alias[^aliases] | Run buffy's smoke test from the buffy clone with `test_buffy(presubmission = TRUE)` after loading `script/vampire` with `devtools::load_all()`; the smoke test checks that the bot cheatsheet commands still work[^vampire-readme]. |
| `buffy-test-submission` | alias[^aliases] | Run buffy's smoke test from the buffy clone with `test_buffy(presubmission = FALSE)` after loading `script/vampire` with `devtools::load_all()`; the smoke test checks that the bot cheatsheet commands still work[^vampire-readme]. |
| `buffy-trunk` | script in this repo's `tools/bin/`[^buffy-trunk-script] | Check out the repository's main branch, or the `ropensci` production branch when `origin` is `ropensci-org/buffy`; options pass to `git checkout`. |
| `gcm` | alias[^aliases] | Run `buffy-trunk`. |
| `ro` | script in this repo's `tools/bin/`[^ro-script] | List the commands available in `tools/bin/`; `ro <pattern>` lists only command names matching the pattern (like `ls tools/bin \| rg <pattern>`). |
| `ro-bot-alert-if-down` | script in the owner's `~/git/bin/`, outside this repo[^alert-script] | Health-check the review API. The [roreviewapi](./roreviewapi.md) plumber API has no route at `/`, so a healthy server answers HTTP 404 at the root; the script treats `404` as UP and anything else as down. |
| `ro-bot-commands` | script in this repo's `tools/bin/`[^bot-commands-script] | Print the list of `@ropensci-review-bot` chat-ops commands with a one-line description of each. |
| `ro-bot-releases` | alias[^aliases] | List the [buffy](./buffy.md) Heroku app's releases, newest first - check when buffy last deployed. |
| `ro-checklist-workday` | script in this repo's `tools/bin/`[^checklist-workday-script] | Open the workday checklist gist in a web browser; the checklist text lives in a GitHub gist rather than in this repo. |
| `ro-commits-monthly` | script in this repo's `tools/bin/`[^commits-monthly-script] | Print a text histogram of the Git commit count per month for the current Git repository, including zero-commit months; `--commits-per-dot NUM` (or a positional `NUM`) marks one dot per NUM commits (default 1). |
| `ro-copy-out` | script in this repo's `tools/bin/`[^copy-out-script] | Print stdin to stdout; with `-c`/`--copy` also copy it to the clipboard. Used as the output stage of the `ro-*` prompt scripts. |
| `ro-dashboard-rerun-failed-workflow` | script in this repo's `tools/bin/`[^dashboard-rerun-failed-workflow-script] | Rerun the failed jobs of a GitHub Actions workflow run of the [Review dashboard](./review-dashboard.md) repository (`ropensci-review-tools/dashboard`) with `gh run rerun <run-id> --failed`. Usage: `ro-dashboard-rerun-failed-workflow <run-id>`. |
| `ro-editors-airtable` | script in this repo's `tools/bin/`[^editors-airtable-script] | Print an aligned terminal table of active editors from the Airtable editors view, excluding Emeritus and On Leave, with columns `name`, `github`, `editor`, `other_langs`, `email`; `-f` / `--fields-to-add FIELD` appends more Airtable fields (repeatable or comma-separated), `--help` prints usage, an example, and the table URL; reads the Airtable token from this repo's `.env`. |
| `ro-email` | alias[^aliases] | Print the reviewtools@ropensci.org address and the reviewtools Google Group URL. |
| `ro-find-on-cran` | script in this repo's `tools/bin/`[^find-on-cran-script] | Open the CRAN page for a package in a web browser. |
| `ro-gh-review` | alias[^aliases] | Run a `gh` command against the [software-review repository](./software-review-repo.md), e.g. `ro-gh-review issue list`. |
| `ro-gh-review-meta` | alias[^aliases] | Run a `gh` command against the software-review-meta repository, e.g. `ro-gh-review-meta issue list`. |
| `ro-jobs` | script in this repo's `tools/bin/`[^jobs-script] | Run every routine job as one sweep, e.g. a morning check. Runs `ro-bot-alert-if-down` and `ro-project-sync` for real; a failing job does not stop the remaining jobs, and the exit status is non-zero if any job failed so a scheduler can alert. Ends with a one-line summary, `system OK\|DOWN \| added N issues and M PRs`, where the count covers the items `ro-project-sync` actually added. |
| `ro-meet-me` | alias[^aliases] | Copy Mauro's Google Calendar booking link to the clipboard. |
| `ro-new` | script in this repo's `tools/bin/`[^new-script] | Scaffold a new `ro-*` command with `ro-new <command-name>`: creates `tools/bin/ro-<command-name>` as an executable bash script containing an empty `RO_TEMPLATE_EOF` heredoc piped to `ro-copy-out`[^copy-out-script], then opens the new file in vim. Rejects invalid names and refuses to overwrite an existing command. |
| `ro-open-dashboard` | script in this repo's `tools/bin/`[^open-dashboard-script] | Open the rOpenSci review dashboard (dashboard.ropensci.org) in a web browser; see [Review dashboard](./review-dashboard.md). |
| `ro-pkgcheck-run` | script in this repo's `tools/bin/`[^pkgcheck-run-script] | Run the local `pkgcheck-dev` Docker image interactively on the current directory, passing the GitHub PAT from `gitcreds`; run it from inside the package being checked. |
| `ro-project-browse` | alias[^aliases] | Open the ropensci GitHub Project board (project 12) in a web browser. |
| `ro-project-item-add` | script in this repo's `tools/bin/`[^project-script] | Bulk-add every open issue of a GitHub repository to the ropensci GitHub Project board (project 12). Usage: `ro-project-item-add <owner/repo>`. |
| `ro-project-item-delete` | script in this repo's `tools/bin/`[^project-delete-script] | Remove every project-board item of a GitHub repository from the ropensci GitHub Project board (project 12). Only the board entry is deleted; the underlying issue is untouched. Usage: `ro-project-item-delete <owner/repo>`. |
| `ro-project-query` | alias[^aliases] | List the ropensci GitHub Project (project 12) items matching a filter query, e.g. `ro-project-query "assignee:@me is:issue"`. |
| `ro-project-status` | alias[^aliases] | Show the Status of the items assigned to you in the current iteration - runs `ro-project-query` with the default query `assignee:@me iteration:@current`. |
| `ro-project-sync` | script in this repo's `tools/bin/`[^project-sync-script] | Add every open issue and pull request of every repository already represented on the ropensci GitHub Project board (project 12), skipping anything already on the board; ends with a count of the items actually added. `--dry-run` prints the report without mutating. |
| `ro-server` | alias[^aliases] | SSH into the Digital Ocean droplet that hosts roreviewapi (reviewbot.ropensci.org). |
| `ro-server-check-gh-pat` | script in this repo's `tools/bin/`[^server-check-script] | Print each expected result, run it, and assert PASS/FAIL for read-only checks that the GitHub PAT used by the roreviewapi container is valid, belongs to `ropensci-review-bot`, can read the rOpenSci editors team, and can write to `ropensci/software-review` issues and `ropensci-review-tools/roreviewapi` (gh-pages). Run on the droplet with `sudo bash /tmp/ro-server-check-gh-pat` from the project directory; exits non-zero if any check fails, and changes nothing. |
| `ro-server-copy` | script in this repo's `tools/bin/`[^copy-script] | Copy a local file to the roreviewapi droplet with `scp`, preserving mode and timestamps. Usage: `ro-server-copy <file> [server-destination]`; with no destination the file lands in `/tmp/` on the server. |
| `ro-server-copy-check-gh-pat` | script in this repo's `tools/bin/`[^copy-check-script] | Copy `ro-server-check-gh-pat` from this repo's `tools/bin/` to `/tmp/` on the roreviewapi droplet, preserving its executable mode. Takes no arguments. |
| `ro-server-pull-env-to-tmp` | script in this repo's `tools/bin/`[^pull-env-script] | Download the roreviewapi `.env` from the droplet to a dated file in local `/tmp/` with `scp` (read-only on the server; contents are never printed). Creates the file with mode 0600, refuses to overwrite an existing destination, and removes partial files on failure. Takes no arguments; `RO_SERVER_ENV_DATE_FORMAT` defaults to `%Y-%d-%m` (set to `%Y-%m-%d` for ISO). |
| `ro-url-airtable-eic-rotation` | alias[^aliases] | Print the Airtable view URL used for the EiC rotation. |
| `ro-vim` | script in this repo's `tools/bin/`[^vim-script] | Open a command's source file in vim, locating it with `which` (e.g. `ro-vim ro-new` opens `tools/bin/ro-new`). Usage: `ro-vim <command-name>`. |
| `ro-web-preview-pr` | script in this repo's `tools/bin/`[^web-preview-script] | Open the Netlify deploy preview of the software-review site for a PR in the default browser. Usage: `ro-web-preview-pr <pr-number>` (a positive integer); `-h` / `--help` prints usage; a missing, extra, or non-numeric argument is rejected with exit status 2. |
| `ro-wiki-setup` | script in this repo's `tools/bin/`[^wiki-setup-script] | Set up the codebase-wiki worktree for a cloned repo: branch, worktree, remotes, guard-hook symlink, git config, and the nested OK project. Usage: `ro-wiki-setup <org>/<repo>`; it never creates a fork, pushes, or restarts the OK server. |
| `test_all` | alias[^aliases] | Set `RRT_TEST_ALL=true` in the current shell, the local opt-in that includes the slow and network tests of the ropensci-review-tools R packages (e.g. pkgcheck, pkgstats) that are otherwise skipped; as a plain assignment it is not exported, so R subprocesses still need the variable set at invocation, as in the pkgcheck test-scenarios plan (`plans/maurolepore/ropensci-system/2026-12-06-pkgcheck-contributing-test-scenarios.md`). |

## Prompt templates

Each prompt script in `tools/bin/` embeds its text in a quoted heredoc and prints it to stdout, so it works from any directory with no separate template file to keep in sync. With `-c`/`--copy` it also copies the text to the clipboard through `ro-copy-out`[^copy-out-script]. Naming follows `ro-learn-<name>` (`ro-learn-full-to-pre-submission-conversion` for the `pre-submission-conversion` text, named after its input format, `ro-learn-checklist-for-any-role`, `ro-learn-draft-issue`, `ro-learn-estimate-stats-compliance`, `ro-learn-pause-system`, `ro-learn-polish-and-update-commands`, `ro-learn-proofreading`, `ro-learn-review`, and `ro-learn-writing`), `ro-checklist-<name>` (`ro-checklist-editor`, `ro-checklist-blog-new-editor`, `ro-checklist-onboard-editor`, `ro-checklist-offboard-editor`, and `ro-checklist-rotate-gh-pat-in-server`, and `ro-checklist-update-pkgcheck-users` - though `ro-checklist-workday` opens a hosted gist instead of printing text), and `ro-pattern-<name>` (`ro-pattern-break`, `ro-pattern-editor-checks-intro`, `ro-pattern-eic-intro`, `ro-pattern-stats-need-pre-submission`, `ro-pattern-estimate-stats-compliance`, `ro-pattern-short-history`, `ro-pattern-repo-stability`, `ro-pattern-large-backlog`, `ro-pattern-large-repo`, `ro-pattern-large-codebase`, `ro-pattern-see-goodpractice`, `ro-pattern-address-goodpractice`, `ro-pattern-pkgcheck-summary-looks-bad`, `ro-pattern-pkgcheck-summary-looks-good`, `ro-pattern-thanks-for-sharing`, `ro-pattern-use-pkgdown-github-pages`, `ro-pattern-hold`, `ro-pattern-inform-change-to-pre-submission`, `ro-pattern-invite-full-submission`, `ro-pattern-on-cran`, `ro-pattern-see-pkgmatch`, `ro-pattern-explain-category`, and `ro-pattern-seems-in-scope`) - ready to paste or to feed a prompt to an agent.

| Template | Description |
| --- | --- |
| `summarize-thread`[^summarize-thread-template] | Analyze a software-review GitHub thread into `Current Status` (from issue labels), `Summary of Events`, and `Next Steps` (action, responsible actor, timeframe), with exact dates for milestones. It refuses to guess when the page has hidden comments behind a "Load more" pagination control, and requires expanding them first. |
| `pre-submission-conversion`[^pre-submission-conversion-template] | Populate a pre-submission-inquiry template (EN, ES, or PT) from the raw first comment of a full-submission issue. |
| `pattern-break`[^pattern-break-template] | Ready-to-paste note announcing an editorial break and when editorial activity resumes; printed by `ro-pattern-break`. |
| `pattern-editor-checks-intro`[^pattern-editor-checks-intro-template] | Ready-to-paste intro to the editor-checks comment: asks the author to address or justify checkbox items (regular bullets are optional), says reviewer search starts once all boxes are checked and that the branch must then stay stable, quotes the dev guide rule to make no changes apart from hot fixes, asks that `mlNN` tags and their sequence be preserved, and says AI may be used except for the human-to-human comments posted on the issue, with a request to disclose any AI use and a link to the rOpenSci AI policy; printed by `ro-pattern-editor-checks-intro`. |
| `pattern-eic-intro`[^pattern-eic-intro-template] | Ready-to-paste Editor-in-Chief intro that summarizes detailed feedback, with hidden example bullets about possible scope, structural issues, and an overly large codebase, and an invitation to ask questions; printed by `ro-pattern-eic-intro`. |
| `pattern-explain-category`[^pattern-explain-category-template] | Ready-to-paste request asking the author to write the package-category explanation again, citing the part of the definition that fits the package and unpacking field-specific terms or tools for the editorial board; includes the example comment and links to both category definitions (data life cycle and statistical); printed by `ro-pattern-explain-category`. |
| `pattern-stats-need-pre-submission`[^pattern-stats-template] | Ready-to-paste quote from the stats dev guide that all statistical software submissions should begin with a pre-submission enquiry, with its source URL; printed by `ro-pattern-stats-need-pre-submission`. |
| `pattern-estimate-stats-compliance`[^pattern-estimate-stats-compliance-template] | Ready-to-paste comment that acknowledges the author's intent to submit a statistical package, points to the `run-srr-compliance` skill to estimate feasibility and pick a submission category before formal srr work, then asks the author to write the category explanation again citing the fitting part of the definition and unpacking field-specific terms; printed by `ro-pattern-estimate-stats-compliance`. |
| `pattern-short-history`[^pattern-short-history-template] | Ready-to-paste comment for a submission whose repo has a short history: flags instability and the need for a stable branch, links the code-frequency graph, and puts the submission on hold with bot reminders every 3 months up to 1 year; printed by `ro-pattern-short-history`. |
| `pattern-repo-stability`[^pattern-repo-stability-template] | Ready-to-paste quote from the dev guide asking the author to keep the branch unchanged during review apart from hot fixes, so reviewers assess a stable version; printed by `ro-pattern-repo-stability`. |
| `pattern-large-backlog`[^pattern-large-backlog-template] | Ready-to-paste note that finding an available editor may take a while because of a large backlog; printed by `ro-pattern-large-backlog`. |
| `pattern-large-repo`[^pattern-large-repo-template] | Ready-to-paste note asking the author to remove large, unnecessary files from the `.git` history, pointing to `git-filter-repo` as recommended by `git filter-branch --help`; printed by `ro-pattern-large-repo`. |
| `pattern-large-codebase`[^pattern-large-codebase-template] | Ready-to-paste hold note for a submission whose statistical properties show a large amount of code: it will be put on hold to prioritize smaller submissions, links the editorial hold policy with 3-month/1-year reminders, and suggests extracting core functionality into a smaller package; has `TODO ADD LINK` and `TODO ADD IMAGE` placeholders to fill in; printed by `ro-pattern-large-codebase`. |
| `pattern-see-goodpractice`[^pattern-see-goodpractice-template] | Ready-to-paste comment directing the author to the details, particularly the recommendations in the "goodpractice" section; printed by `ro-pattern-see-goodpractice`. |
| `pattern-address-goodpractice`[^pattern-address-goodpractice-template] | Ready-to-paste comment asking the author to expand the goodpractice details and consider addressing its findings, also suggesting `jarl check .` and `checktor::checktor()`; printed by `ro-pattern-address-goodpractice`. |
| `pattern-pkgcheck-summary-looks-bad`[^pattern-pkgcheck-summary-looks-bad-template] | Ready-to-paste comment stating that the `check package` summary shows a few issues required before engaging a handling editor, with a code block to fill in; printed by `ro-pattern-pkgcheck-summary-looks-bad`. |
| `pattern-pkgcheck-summary-looks-good`[^pattern-pkgcheck-summary-looks-good-template] | Ready-to-paste one-line comment stating that the `check package` summary shows the package is in general good shape; printed by `ro-pattern-pkgcheck-summary-looks-good`. |
| `pattern-use-pkgdown-github-pages`[^pattern-use-pkgdown-github-pages-template] | Ready-to-paste note that a pkgdown site is already present in the branch, linking to `usethis::use_pkgdown_github_pages()` for publishing it to the `gh-pages` branch; printed by `ro-pattern-use-pkgdown-github-pages`. |
| `pattern-thanks-for-sharing`[^pattern-thanks-for-sharing-template] | Ready-to-paste one-line comment thanking the author for sharing their work with the rOpenSci community; printed by `ro-pattern-thanks-for-sharing`. |
| `checklist-onboard-editor`[^checklist-onboard-editor-template] | Onboarding checklist for a new guest or full editor - the details to collect, the links used at each step, the full-editor and guest-editor setup items (each split into Invite and Confirm sub-tasks), and a hidden TODO block for items to send in one email. |
| `checklist-offboard-editor`[^checklist-offboard-editor-template] | Offboarding checklist for an editor who is leaving, mirroring the dev guide - thank them, tell staff so the newsletter announces the departure, remove them from the "editors-only" channel and the GitHub editors team, edit `team.json`, remove Airtable access and relabel them "Emeritus" there, then check the generated editor lists the next day. |
| `checklist-editor`[^checklist-editor-template] | Ready-to-paste editor-checks comment for a submission issue: the required dev-guide checkboxes for the author to address or justify, a request to keep the `mlNN` tag sequence and the branch stable, a note that AI must not write the posted comments, and a hidden TODO block of Mauro's review commands. |
| `checklist-blog-new-editor`[^checklist-blog-new-editor-template] | Details to collect from a new editor for their welcome blog post - full name and preferred spelling, headshot, links, the date they joined, a bio, and a quote about why they joined; links to the 2024 editors post as an example. |
| `checklist-rotate-gh-pat-in-server`[^checklist-rotate-gh-pat-in-server-template] | Checklist for rotating the GitHub PAT used in the roreviewapi server's `.env` - create and test a new token, update the `.env` and restart the service, notify staff, and revoke the old token; printed by `ro-checklist-rotate-gh-pat-in-server`. |
| `learn-checklist-for-any-role`[^learn-checklist-for-any-role-template] | Prompt for a terse, action-oriented workflow checklist for any rOpenSci role based strictly on one dev-guide URL - required R and bot commands, deadlines, and direct links in sequence, optional background and style nits in a separate tail section, output escaped for pasting into a GitHub issue; printed by `ro-learn-checklist-for-any-role`. |
| `learn-draft-issue`[^learn-draft-issue-template] | Prompt for an agent asked to draft an issue and its PR: write both as one plan in `plans/<owner>/<repo>/` with a short title that becomes the fix's commit message and NEWS entry, a "Relates to" list whose issue/PR references unfurl into titles, and a description following `ro-learn-writing`; ask before filing, then re-index the plan to the issue number and commit; on request, branch for the PR as `<number>_<slug>`; ends with a hand-edited issue and PR as a style example; printed by `ro-learn-draft-issue`. |
| `estimate-stats-compliance`[^estimate-stats-compliance-template] | Prompt to assess whether an R package is likely to meet rOpenSci's Statistical Software peer review standards and which category fits best - downloads the General and category-specific standards with `srr`, judges every standard Y/N/NA on potential compliance, scores each set as Y / (Y + N + NA), and writes a verifiable report to `srr/standards-compliance.md`; printed by `ro-learn-estimate-stats-compliance`. |
| `checklist-update-pkgcheck-users`[^checklist-update-pkgcheck-users-template] | Checklist for rebuilding the pkgcheck Docker images via workflow dispatch and restarting the roreviewapi service, ending with a `check package` test; printed by `ro-checklist-update-pkgcheck-users`. |
| `learn-polish-and-update-commands`[^learn-polish-and-update-commands-template] | Instructions for an agent asked to update the KB or index the last commit: polish the `ro-*` commands in that commit, add `-h` help, add `-c`/`--copy` only where the command prints text, document them in this KB, and commit; printed by `ro-learn-polish-and-update-commands`. |
| `learn-review`[^learn-review-template] | Prompt for a reviewer asked to review a local branch: table findings by confidence and severity (both 0-100%) with summary and type columns, follow with detail bullets, self-review to raise confidence below 80%, report the results again, and start with a tldr; printed by `ro-learn-review`. |
| `learn-pause-system`[^learn-pause-system-template] | Notes for putting the software-review system on pause over a holiday: add and later remove a vacation message in the issue templates and the bot's welcome response, with links to older PRs; printed by `ro-learn-pause-system`. |
| `pattern-hold`[^pattern-hold-template] | Ready-to-paste dev-guide quote that a submission can be put on hold, revisited every 3 months and closed after a year; printed by `ro-pattern-hold`. |
| `pattern-inform-change-to-pre-submission`[^pattern-inform-change-to-pre-submission-template] | Ready-to-paste comment informing the author that the submission was turned into a pre-submission because it seems a more suitable context for the preliminary discussion; printed by `ro-pattern-inform-change-to-pre-submission`. |
| `pattern-invite-full-submission`[^pattern-invite-full-submission-template] | Ready-to-paste comment inviting the author to open a full submission after a positive pre-submission discussion, noting that the pre-submission will be closed and that a back-link to the full submission will appear below; printed by `ro-pattern-invite-full-submission`. |
| `pattern-on-cran`[^pattern-on-cran-template] | Ready-to-paste note that the package is already on CRAN and that review feedback may bring renaming and breaking changes; printed by `ro-pattern-on-cran`. |
| `pattern-see-pkgmatch`[^pattern-see-pkgmatch-template] | Ready-to-paste note pointing to the pkgmatch results to spot similar packages the authors may not know about; printed by `ro-pattern-see-pkgmatch`. |
| `pattern-seems-in-scope`[^pattern-seems-in-scope-template] | Ready-to-paste note that the package seems in scope pending the handling editor's deeper checks; printed by `ro-pattern-seems-in-scope`. |
| `learn-writing`[^learn-writing-template] | Prompt for clear writing based on Gopen and Swan's "The Science of Scientific Writing": its seven reader-expectation principles; printed by `ro-learn-writing`. |
| `learn-proofreading`[^learn-proofreading-template] | Prompt for an agent asked to proofread a file: work paragraph by paragraph with a TODO list for each top-level section, fix spelling, grammar, and minor problems, flag unclear or ambiguous sentences with FIXME comments, and report only changes; printed by `ro-learn-proofreading`. |

## Help

Every script in `tools/bin/` answers `-h` / `--help` with its purpose, `Usage:`, and one or more examples, then exits without doing work. The examples below are the canonical invocations; they are also printed by `--help`[^ro-script].

| Command | Example |
| --- | --- |
| `buffy-trunk` | `buffy-trunk -q` |
| `ro` | `ro pattern` |
| `ro-bot-commands` | `ro-bot-commands` |
| `ro-checklist-blog-new-editor` | `ro-checklist-blog-new-editor` |
| `ro-checklist-editor` | `ro-checklist-editor` |
| `ro-checklist-offboard-editor` | `ro-checklist-offboard-editor` |
| `ro-checklist-onboard-editor` | `ro-checklist-onboard-editor` |
| `ro-checklist-rotate-gh-pat-in-server` | `ro-checklist-rotate-gh-pat-in-server` |
| `ro-checklist-update-pkgcheck-users` | `ro-checklist-update-pkgcheck-users` |
| `ro-checklist-workday` | `ro-checklist-workday` |
| `ro-commits-monthly` | `ro-commits-monthly --commits-per-dot 10` |
| `ro-dashboard-rerun-failed-workflow` | `ro-dashboard-rerun-failed-workflow 1234567890` |
| `ro-editors-airtable` | `ro-editors-airtable -f comfort_other_langs,Affiliation` |
| `ro-find-on-cran` | `ro-find-on-cran pkgcheck` |
| `ro-jobs` | `ro-jobs` |
| `ro-learn-checklist-for-any-role` | `ro-learn-checklist-for-any-role` |
| `ro-learn-draft-issue` | `ro-learn-draft-issue` |
| `ro-learn-estimate-stats-compliance` | `ro-learn-estimate-stats-compliance` |
| `ro-learn-full-to-pre-submission-conversion` | `ro-learn-full-to-pre-submission-conversion 842` |
| `ro-learn-pause-system` | `ro-learn-pause-system` |
| `ro-learn-polish-and-update-commands` | `ro-learn-polish-and-update-commands` |
| `ro-learn-proofreading` | `ro-learn-proofreading` |
| `ro-learn-review` | `ro-learn-review` |
| `ro-learn-writing` | `ro-learn-writing` |
| `ro-learn-summarize-thread` | `ro-learn-summarize-thread` |
| `ro-new` | `ro-new pattern-my-case` |
| `ro-pattern-address-goodpractice` | `ro-pattern-address-goodpractice` |
| `ro-pattern-break` | `ro-pattern-break` |
| `ro-pattern-editor-checks-intro` | `ro-pattern-editor-checks-intro` |
| `ro-pattern-eic-intro` | `ro-pattern-eic-intro` |
| `ro-pattern-estimate-stats-compliance` | `ro-pattern-estimate-stats-compliance` |
| `ro-pattern-hold` | `ro-pattern-hold` |
| `ro-pattern-inform-change-to-pre-submission` | `ro-pattern-inform-change-to-pre-submission` |
| `ro-pattern-invite-full-submission` | `ro-pattern-invite-full-submission` |
| `ro-pattern-large-backlog` | `ro-pattern-large-backlog` |
| `ro-pattern-large-codebase` | `ro-pattern-large-codebase` |
| `ro-pattern-large-repo` | `ro-pattern-large-repo` |
| `ro-pattern-on-cran` | `ro-pattern-on-cran` |
| `ro-pattern-pkgcheck-summary-looks-bad` | `ro-pattern-pkgcheck-summary-looks-bad` |
| `ro-pattern-pkgcheck-summary-looks-good` | `ro-pattern-pkgcheck-summary-looks-good` |
| `ro-pattern-repo-stability` | `ro-pattern-repo-stability` |
| `ro-pattern-see-goodpractice` | `ro-pattern-see-goodpractice` |
| `ro-pattern-see-pkgmatch` | `ro-pattern-see-pkgmatch` |
| `ro-pattern-seems-in-scope` | `ro-pattern-seems-in-scope` |
| `ro-pattern-short-history` | `ro-pattern-short-history` |
| `ro-pattern-stats-need-pre-submission` | `ro-pattern-stats-need-pre-submission` |
| `ro-pattern-thanks-for-sharing` | `ro-pattern-thanks-for-sharing` |
| `ro-pattern-use-pkgdown-github-pages` | `ro-pattern-use-pkgdown-github-pages` |
| `ro-pkgcheck-run` | `ro-pkgcheck-run  # from the package directory` |
| `ro-project-item-add` | `ro-project-item-add ropenscilabs/statistical-software-review` |
| `ro-project-item-delete` | `ro-project-item-delete ropenscilabs/statistical-software-review` |
| `ro-project-sync` | `ro-project-sync --dry-run` |
| `ro-server-check-gh-pat` | `sudo bash /tmp/ro-server-check-gh-pat  # on the droplet` |
| `ro-server-copy` | `ro-server-copy ro-server-check-gh-pat` |
| `ro-server-copy-check-gh-pat` | `ro-server-copy-check-gh-pat` |
| `ro-server-pull-env-to-tmp` | `ro-server-pull-env-to-tmp` |
| `ro-web-preview-pr` | `ro-web-preview-pr 142` |
| `ro-wiki-setup` | `ro-wiki-setup ropensci-org/buffy` |

## Related

- [roreviewapi](./roreviewapi.md) - the droplet-hosted plumber API these tools operate on
- [Software peer-review infrastructure architecture](./software-peer-review-architecture.md) - the official system this tooling is not part of

[^commits-monthly-script]: Source `commits-monthly-script` - see frontmatter `sources`.
[^aliases]: Source `aliases` - see frontmatter `sources`.
[^zshrc]: Source `zshrc` - see frontmatter `sources`.
[^project-script]: Source `project-script` - see frontmatter `sources`.
[^project-delete-script]: Source `project-delete-script` - see frontmatter `sources`.
[^project-sync-script]: Source `project-sync-script` - see frontmatter `sources`.
[^alert-script]: Source `alert-script` - see frontmatter `sources`.
[^jobs-script]: Source `jobs-script` - see frontmatter `sources`.
[^server-check-script]: Source `server-check-script` - see frontmatter `sources`.
[^copy-script]: Source `copy-script` - see frontmatter `sources`.
[^copy-check-script]: Source `copy-check-script` - see frontmatter `sources`.
[^pull-env-script]: Source `pull-env-script` - see frontmatter `sources`.
[^editors-airtable-script]: Source `editors-airtable-script` - see frontmatter `sources`.
[^summarize-thread-template]: Source `summarize-thread-template` - see frontmatter `sources`.
[^pre-submission-conversion-template]: Source `pre-submission-conversion-template` - see frontmatter `sources`.
[^checklist-onboard-editor-template]: Source `checklist-onboard-editor-template` - see frontmatter `sources`.
[^checklist-offboard-editor-template]: Source `checklist-offboard-editor-template` - see frontmatter `sources`.
[^checklist-editor-template]: Source `checklist-editor-template` - see frontmatter `sources`.
[^checklist-blog-new-editor-template]: Source `checklist-blog-new-editor-template` - see frontmatter `sources`.
[^checklist-rotate-gh-pat-in-server-template]: Source `checklist-rotate-gh-pat-in-server-template` - see frontmatter `sources`.
[^pattern-stats-template]: Source pattern-stats-template - see frontmatter `sources`.
[^pattern-break-template]: Source `pattern-break-template` - see frontmatter `sources`.
[^pattern-editor-checks-intro-template]: Source `pattern-editor-checks-intro-template` - see frontmatter `sources`.
[^pattern-eic-intro-template]: Source `pattern-eic-intro-template` - see frontmatter `sources`.
[^pattern-short-history-template]: Source pattern-short-history-template - see frontmatter `sources`.
[^pattern-repo-stability-template]: Source pattern-repo-stability-template - see frontmatter `sources`.
[^pattern-large-backlog-template]: Source pattern-large-backlog-template - see frontmatter `sources`.
[^pattern-large-repo-template]: Source pattern-large-repo-template - see frontmatter `sources`.
[^pattern-see-goodpractice-template]: Source pattern-see-goodpractice-template - see frontmatter `sources`.
[^pattern-address-goodpractice-template]: Source `pattern-address-goodpractice-template` - see frontmatter `sources`.
[^pattern-pkgcheck-summary-looks-bad-template]: Source `pattern-pkgcheck-summary-looks-bad-template` - see frontmatter `sources`.
[^pattern-pkgcheck-summary-looks-good-template]: Source `pattern-pkgcheck-summary-looks-good-template` - see frontmatter `sources`.
[^pattern-use-pkgdown-github-pages-template]: Source pattern-use-pkgdown-github-pages-template - see frontmatter `sources`.
[^learn-checklist-for-any-role-template]: Source learn-checklist-for-any-role-template - see frontmatter `sources`.
[^estimate-stats-compliance-template]: Source `estimate-stats-compliance-template` - see frontmatter `sources`.
[^pattern-estimate-stats-compliance-template]: Source `pattern-estimate-stats-compliance-template` - see frontmatter `sources`.
[^ro-script]: Source `ro-script` - see frontmatter `sources`.
[^bot-commands-script]: Source `bot-commands-script` - see frontmatter `sources`.
[^new-script]: Source `new-script` - see frontmatter `sources`.
[^copy-out-script]: Source `copy-out-script` - see frontmatter `sources`.
[^checklist-workday-script]: Source `checklist-workday-script` - see frontmatter `sources`.
[^pattern-large-codebase-template]: Source `pattern-large-codebase-template` - see frontmatter `sources`.
[^pattern-thanks-for-sharing-template]: Source `pattern-thanks-for-sharing-template` - see frontmatter `sources`.
[^web-preview-script]: Source `web-preview-script` - see frontmatter `sources`.
[^checklist-update-pkgcheck-users-template]: Source `checklist-update-pkgcheck-users-template` - see frontmatter `sources`.
[^find-on-cran-script]: Source `find-on-cran-script` - see frontmatter `sources`.
[^buffy-trunk-script]: Source `buffy-trunk-script` - see frontmatter `sources`.
[^dashboard-rerun-failed-workflow-script]: Source `dashboard-rerun-failed-workflow-script` - see frontmatter `sources`.
[^vampire-readme]: Source `vampire-readme` - see frontmatter `sources`.
[^learn-pause-system-template]: Source `learn-pause-system-template` - see frontmatter `sources`.
[^learn-polish-and-update-commands-template]: Source `learn-polish-and-update-commands-template` - see frontmatter `sources`.
[^learn-review-template]: Source `learn-review-template` - see frontmatter `sources`.
[^learn-draft-issue-template]: Source `learn-draft-issue-template` - see frontmatter `sources`.
[^learn-writing-template]: Source `learn-writing-template` - see frontmatter `sources`.
[^learn-proofreading-template]: Source `learn-proofreading-template` - see frontmatter `sources`.
[^pattern-hold-template]: Source `pattern-hold-template` - see frontmatter `sources`.
[^pattern-on-cran-template]: Source `pattern-on-cran-template` - see frontmatter `sources`.
[^pattern-see-pkgmatch-template]: Source `pattern-see-pkgmatch-template` - see frontmatter `sources`.
[^pattern-seems-in-scope-template]: Source `pattern-seems-in-scope-template` - see frontmatter `sources`.
[^pkgcheck-run-script]: Source `pkgcheck-run-script` - see frontmatter `sources`.
[^wiki-setup-script]: Source `wiki-setup-script` - see frontmatter `sources`.
[^pattern-inform-change-to-pre-submission-template]: Source `pattern-inform-change-to-pre-submission-template` - see frontmatter `sources`.
[^pattern-invite-full-submission-template]: Source `pattern-invite-full-submission-template` - see frontmatter `sources`.
