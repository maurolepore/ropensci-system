---
type: Plan
status: draft
description: "Issue draft: each full-submission template adds 0/editorial-team-prep and says a pre-submission comes first (required for stats, tentative for the rest). Replaces the closed #132."
---
# Label full submissions and point authors to pre-submissions

Replaces [software-review-meta#132](https://github.com/ropensci/software-review-meta/issues/132), closed after a long discussion; this issue keeps only the two template changes. Related: [dev_guide#1082](../dev_guide/1082_all-software-must-start-with-a-pre-submission-inquiry.md), and [buffy detecting full submissions by label](../../ropensci-org/buffy/2026-12-30-detect-full-submissions-by-label.md), which depends on this one.

## Issue draft

Repo: `ropensci/software-review-meta` · Assignee: `maurolepore`

Title: Label full submissions and point authors to pre-submissions

````markdown
Relates to:
- https://github.com/ropensci/software-review-meta/issues/132
- https://github.com/ropensci/software-review-meta/issues/130
- ropensci/dev_guide#1082

---

Authors sometimes open a full submission when they should start with a pre-submission, and full submissions only get the `0/editorial-team-prep` label when an editor adds it by hand.

I'd like each full-submission template to:

- add the label `0/editorial-team-prep`, as the pre-submission templates already add `0/presubmission`
- say in its description that a pre-submission comes first: required for stats, and we're moving towards always requiring one for the rest
````

## Comment on #132 (stays closed)

````markdown
I'll follow up here:

- ropensci/software-review-meta#N
````

## Notes for the PR (to ropensci/software-review)

All four full-submission templates in `.github/ISSUE_TEMPLATE/` get `labels: "0/editorial-team-prep"`; F needs it too, so buffy can detect every full submission by label. All four get a sentence in front of their current `about:`: tentative for A, D and I; firm for F, since stats already must start with a pre-submission (the stats template is the only place an author picking it would see that).

The base is the `about:` text restored on 2027-01-04, when the holiday banner (added in software-review `4c99adf`) is reverted; open the PR after that revert. Spanish and Portuguese wording needs a native-speaker check.

| Template | `about:` after the revert | Proposed `about:` |
| --- | --- | --- |
| A (English) | Use this template to submit software for review | We're moving towards always requiring a pre-submission. Use this template to submit software for review |
| D (Spanish) | Usa esta plantilla para enviar un software a revisar en Español (Experimental) | Estamos avanzando hacia exigir siempre una consulta previa. Usa esta plantilla para enviar un software a revisar en Español (Experimental) |
| I (Portuguese) | Use este modelo para enviar um software para revisão | Estamos caminhando para sempre exigir uma pré-submissão. Use este modelo para enviar um software para revisão |
| F (stats) | Use this template to submit statistical software for review | Statistical software must start with a pre-submission inquiry. Use this template to submit statistical software for review |
