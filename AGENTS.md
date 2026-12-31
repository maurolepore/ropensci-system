---
type: AgentGuide
title: AGENTS.md - rOpenSci knowledge base
description: Orientation and working rules for agents in this OKF knowledge base.
---

# AGENTS.md - rOpenSci knowledge base

This directory is a **knowledge base for all things rOpenSci**, particularly the [software peer-review program](https://ropensci.org/software-review/). It is an [OpenKnowledge](https://openknowledge.ai) project in **Open Knowledge Format (OKF) v0.2**.

## Layout

- `index.md` - bundle root (declares `okf_version`), the entry point.
- `concepts/` - curated knowledge, one concept per file. Start at [software-peer-review-architecture](concepts/software-peer-review-architecture.md).
- `plans/<owner>/<repo>/` - implementation plans, one plan per unit of work (typically one GitHub issue or PR): the path mirrors the GitHub repo where the work happens (`plans/maurolepore/ropensci-system/` for this KB, `plans/ropensci-org/buffy/` for the buffy clone). **This directory is the per-ticket store** - there is no separate `tickets/` tree; all notes, decisions, and drafts for a ticket live in its single plan file (append, don't split). Issue/PR plans MUST be named `<number>_<slug>.md` using the GitHub issue/PR number as the prefix (e.g. `plans/ropensci-org/buffy/142_set-hold-reminder.md`; the PR branch takes the same `<number>_<slug>` name), because the numeric prefix is the recoverable `gh` handle (`gh issue view 142 --repo ropensci-org/buffy`, or the matching PR/branch). Repo-wide (non-ticket) plans use `YYYY-MM-DD-<topic>.md`. Plans are working documents: committed to git, outside OK scope (`.okignore`), so read and write them with native tools; no `sources` requirement.
- `<org>/<repo>/` - cloned GitHub repositories (`ropensci/`, `ropensci-org/`, `ropensci-review-tools/`, `ropenscilabs/`). These are **reference material**, excluded from the knowledge graph via `.okignore`. Read them with native tools (`read`/`grep`); never add or edit files inside them - no personal `AGENTS.md` bridges or other local-only files: shared repos must contain only shared content. Repo-specific facts already live in `concepts/`.
- `<org>/<repo>-wiki/` - git worktrees of the clones on a dedicated `wiki` branch, each its own OpenKnowledge project holding an agent-authored **codebase wiki** (`wiki/`), pushed to the user's fork (`mine` remote), never upstream. Code-level "how" questions should read these wikis first. To add one for a new repo follow the [setup recipe](concepts/codebase-wiki-setup.md); to work a feature on any cloned repo, follow the [working-a-feature workflow](concepts/codebase-wiki-setup.md#working-a-feature-eg-buffy142) (manage here, code in the clone, document in the wiki worktree).
  - `ropenscilabs/statistical-software-review/` - the test/sandbox review repository used to try out editorial tooling (buffy) without touching production; referenced in the 2022 chatops blog post's "initial preparation / installation steps" ([live issues](https://github.com/ropenscilabs/statistical-software-review/issues)).

- `tools/` - maurolepore's personal, unofficial shell tooling: `aliases.zsh` (sourced by the dotfiles `zshrc`) and `bin/` helper scripts (on `PATH`). Prompt, checklist, and pattern scripts embed their text as a quoted heredoc and print it to stdout, so they work from any directory without a separate template file; described in [personal-ops-tooling](concepts/personal-ops-tooling.md).
- `scripts/` - setup helpers (e.g. `clone-repos.sh`).

## Repos, wikis, and remotes (applies to every clone)

For any cloned repo `<org>/<repo>` that has a codebase wiki, the convention is the same everywhere:

- The **wiki worktree is always at `<org>/<repo>-wiki/`** — a git worktree of the clone on the dedicated `wiki` branch; it holds the OpenKnowledge codebase-wiki project (`wiki/`).
- The **fork remote is always `mine`** = `git@github.com:maurolepore/<repo>.git`.
- **Push rules:** in the code worktree (`<org>/<repo>/`), push only approved feature branches to `origin` (upstream) and PR there; in the wiki worktree (`<org>/<repo>-wiki/`), push only the `wiki` branch to `mine`. Conversely, `wiki` never goes to `origin`, and feature branches never go to `mine`.
- Both worktrees share one remote config, so a **`pre-push` hook installed in the clone enforces the rules in every worktree**: `mine` only ever receives `refs/heads/wiki`, `origin` never does. On violation it rejects the push and prints the correct command to run. The hook is a **symlink to the canonical, versioned `scripts/wiki-pre-push`** in this KB - one repo-generic copy for every wiki, never a per-clone copy (it derives both worktrees from the common gitdir and the remote coordinates from the clone's own config). `tools/bin/ro-wiki-setup <org>/<repo>` installs it as part of the deterministic setup for every new wiki. Point the repo's `core.hooksPath` at `.git/hooks` with an ABSOLUTE path (a global `core.hooksPath` such as `~/.config/git/hooks` otherwise silently disables `.git/hooks`, and a relative one breaks in worktrees) and keep any global hooks (e.g. a `commit-msg`) reachable there. `branch.wiki.pushRemote = mine` additionally makes a bare `git push` on the wiki branch correct by default.
- Setup/refresh recipes and the working-a-feature loop: [codebase-wiki-setup](concepts/codebase-wiki-setup.md).
- Current wikis live in the concept doc's table; add wikis lazily, only for actively worked repos.

## Keeping the KB true (end-of-task rule — part of finishing)

Documentation debt is this KB's default failure mode, so updating the docs is part of the task itself: whenever your task changes anything the docs below describe, update them **in the same turn**, before the final commit:

When asked to "update the KB", "index the last commit", or anything similar, always invoke `ro-learn-polish-and-update-commands` and follow the instructions it prints.

1. **`AGENTS.md`** (root and org-level files in the KB tree) — layout, conventions, structure
2. **`index.md`** — concept list, Conventions section
3. **`plans/**` — plans are working documents; reconcile with a dated addendum when a completed task departs from or supersedes a plan's design (never silently rewrite history)
4. **Concept "current" tables** (e.g. the wikis table in [codebase-wiki-setup](concepts/codebase-wiki-setup.md)) — instance lists

If a doc truly cannot be updated now, leave `(TODO: needs reconcile — <date>)` in it and surface that in your summary. This rule binds every agent working in this tree, including sessions rooted inside the clones (it reaches them through the parent `AGENTS.md` chain), for both KB markdown and clone-adjacent changes.

## Reviewing a local branch

When asked to review a local branch, call `ro-learn-review` and follow the instructions it prints.

## Drafting an issue or PR

When asked to draft an issue or PR, call `ro-learn-draft-issue` and follow the instructions it prints.

## Git model

- The KB repo tracks curated content and plans (`index.md`, `concepts/`, `plans/`, `AGENTS.md`, `.gitignore`, `.okignore`, `scripts/`). The `<org>/` clone dirs are **gitignored** - clones are independent repos and never enter KB history.
- Re-materialize clones on a fresh checkout with `scripts/clone-repos.sh`.
- Working from inside a clone: every clone carries its own `AGENTS.md` bridge pointing back here (KB root = two levels up) with a summary of how that repo fits the big picture, and the cross-repo working rules.

## Working in this repo (tool rules)

- **Markdown in `index.md` and `concepts/` is in OK scope**: read/write it ONLY via the OpenKnowledge MCP tools (`exec`, `write`, `edit`, `search`, `lint`, `audit`). The project-local `open-knowledge` skill is the authoritative contract - load it before touching markdown. Never use native file tools on in-scope `.md`.
- **Markdown inside `<org>/<repo>/` clones is out of scope** (`.gitignore`) - native tools are fine there.
- **OKF rules**: every concept doc needs frontmatter with a non-empty `type` (use `type: Concept`); record provenance in `sources` (with `id`s + `[^id]` footnotes in the body); timestamps are ISO 8601 with explicit UTC offset; standard Markdown links, no wiki-links.
- **Grounding**: every factual claim cites a source in frontmatter `sources` - prefer paths into the local clones plus the canonical URL. Do not fabricate; mark gaps as `(TODO: needs source)`.
- **Quoted text must cite its exact source**: when a document quotes text and credits it with a URL (e.g. a blockquote followed by `> -- <url>`), the URL must point to the specific page - and the anchor, where one exists - where that passage appears. Never replace such a citation with a site root, homepage, or "canonical" URL; the reader must be able to follow the link and land on the exact quote. The "canonical URL" in the `sources` rule above is provenance metadata, not a license to widen a quote's attribution.
- **Secrets**: never record secret values (tokens, keys). Config-var NAMES only, values redacted.

## Writing style

maurolepore's preference for docs in this KB: useful, disclosing information gradually from high level to detail, and as maintainable as possible.

- **Disclose progressively**: the Summary is one or two plain sentences at the highest level - enough for a reader to know what the doc is about and whether to go deeper. Details live further down, in tables/sections or in the linked concept docs. Write each level so detail gets added below it without rewriting what is above.
- **One fact, one home**: never copy reference-level detail (or code) into the Summary or across docs - duplicated text rots out of sync and fights every future expansion. Describe in a sentence, link to the anchor.
- **Quiet tone**: state every fact once, plainly. Ownership too - "maurolepore's personal tools." already implies unofficial, so no CAPS, no shouted disclaimers, no repeated warnings within a doc.
- **Document the present**: a doc says how things are, not how they got that way - renames, moves, and dates are git history's job. Keep history only when the history is itself the subject.
- **Describe, don't paste code**: for each command/script, an inventory table gives name plus a one-sentence behavior description, sorted alphabetically, with the source file referenced via frontmatter `sources` + footnote; `which` locates commands. A concept doc says what a thing is and when to reach for it - the source is the full story.

Pattern source: the [personal-ops-tooling](concepts/personal-ops-tooling.md) rewrite.

## Boundaries

- **External resources are read-only**: web fetch, `gh api` GETs, `heroku apps:info|config:json|logs` are fine; never mutate remote state.
- **No git mutations** (`commit`, `push`, branch changes in clones) unless the user explicitly asks. Exception: the KB repo's own working tree must be **committed immediately as you finish each task** - don't leave changes uncommitted when the task ends, or that work spills into some other agent's task.
- **Agent commits credit the agent as co-author**: every commit made by an agent MUST include the agent's details as a `Co-Authored-By` trailer in the commit message, using the agent's model + harness identity and a no-reply address, e.g. `Co-Authored-By: GLM-5.3-Flash (OpenCode) <noreply@z.ai>`. Human commits are unaffected.
- New orgs/repos may be cloned into their `<org>/` directory when relevant (`gh repo clone <org>/<repo> <org>/<repo>`).

## Useful commands

- `ok lint` / `ok audit` - validate markdown + links after edits.
- `ok seed --list-packs` / `ok start` - OK tooling.
- `heroku apps:info radiant-garden-91913` - live buffy deployment (read-only).

## Status

First content pass (2026-10-22): software peer-review infrastructure architecture (see `concepts/`). See the bootstrap plan at `plans/maurolepore/ropensci-system/2026-10-22-ropensci-kb-bootstrap.md`.
