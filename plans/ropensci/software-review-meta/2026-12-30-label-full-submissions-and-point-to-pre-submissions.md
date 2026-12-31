---
type: Plan
status: draft
description: "Issue draft: each full-submission template adds 0/editorial-team-prep and says we're moving towards always requiring a pre-submission. Replaces the closed #132."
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
- say in its description that we're moving towards always requiring a pre-submission
````

## Comment on #132 (stays closed)

````markdown
I'll follow up here:

- ropensci/software-review-meta#N
````

## Notes for the PR (to ropensci/software-review)

The four full-submission templates in `.github/ISSUE_TEMPLATE/` each get `labels: "0/editorial-team-prep"` and a new `about:`. Stats already must start with a pre-submission, so F says so plainly instead of tentatively. Spanish and Portuguese wording needs a native-speaker check.

| Template | Proposed `about:` |
| --- | --- |
| A (English) | We're moving towards always requiring a pre-submission inquiry first. Use this template to submit software for review |
| F (stats) | Statistical software must start with a pre-submission inquiry. Use this template once the editors invite you to submit |
| D (Spanish) | Estamos avanzando hacia exigir siempre una consulta previa al envío. Usa esta plantilla para enviar un software a revisar en Español (Experimental) |
| I (Portuguese) | Estamos caminhando para sempre exigir uma consulta de pré-submissão. Use este modelo para enviar um software para revisão |

Every `about:` currently starts with the holiday banner, which runs until 2027-01-04: keep it if the PR merges before then, drop it after.
