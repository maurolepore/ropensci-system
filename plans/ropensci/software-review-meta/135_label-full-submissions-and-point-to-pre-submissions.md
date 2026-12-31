---
type: Plan
status: draft
description: "Issue draft: each full-submission template adds 0/editorial-team-prep and says all submissions should start with a pre-submission enquiry. Replaces the closed #132."
---
# Label full submissions and point authors to pre-submissions

Filed as [ropensci/software-review-meta#135](https://github.com/ropensci/software-review-meta/issues/135), assigned to maurolepore. A proposal: maurolepore will settle the wording with maelle.

Replaces [software-review-meta#132](https://github.com/ropensci/software-review-meta/issues/132), closed after a long discussion; this issue keeps only the two template changes. Related: [dev_guide#1082](../dev_guide/1082_all-software-must-start-with-a-pre-submission-inquiry.md), and [buffy detecting full submissions by label](../../ropensci-org/buffy/176_detect-full-submissions-by-label.md), which depends on this one.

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
- say in its description that all submissions should start with a pre-submission enquiry, and that the template is for submitting after an invitation from a pre-submission
````

## Comment on #132 (stays closed)

[Posted](https://github.com/ropensci/software-review-meta/issues/132#issuecomment-8240623476).

````markdown
I'll follow up here:

- ropensci/software-review-meta#135
````

## Notes for the PR (to ropensci/software-review)

All four full-submission templates in `.github/ISSUE_TEMPLATE/` get `labels: "0/editorial-team-prep"`; F needs it too, so buffy can detect every full submission by label. All four get the same `about:` wording (maurolepore's): "All submissions should start with a pre-submission enquiry. Use this template to submit (statistical) software following an invitation from a pre-submission.", with "statistical" only in F.

The base is the `about:` text restored on 2027-01-04, when the holiday banner (added in software-review `4c99adf`) is reverted; open the PR after that revert. Spanish and Portuguese wording needs a native-speaker check.

| Template | `about:` after the revert | Proposed `about:` |
| --- | --- | --- |
| A (English) | Use this template to submit software for review | All submissions should start with a pre-submission enquiry. Use this template to submit software following an invitation from a pre-submission. |
| D (Spanish) | Usa esta plantilla para enviar un software a revisar en Español (Experimental) | Todos los envíos deben comenzar con una consulta previa. Usa esta plantilla para enviar un software a revisar en Español (Experimental) tras recibir una invitación en una consulta previa. |
| I (Portuguese) | Use este modelo para enviar um software para revisão | Todas as submissões devem começar com uma consulta de pré-submissão. Use este modelo para enviar um software para revisão após um convite em uma consulta de pré-submissão. |
| F (stats) | Use this template to submit statistical software for review | All submissions should start with a pre-submission enquiry. Use this template to submit statistical software following an invitation from a pre-submission. |

## PR draft

Repo: `ropensci/software-review`. Local branch `135_label-full-submissions-and-point-to-pre-submissions`, commit `f6298f9` (message = this PR draft), not pushed, based on `un-pause` (`7808a17`, the holiday-banner revert, PR [#838](https://github.com/ropensci/software-review/pull/838), merging on 2027-01-04), so its diff shows only this change. Open the PR with base `un-pause`; when #838 merges and `un-pause` is deleted, GitHub retargets it to `main` (the default branch, so the closing keywords apply). Merge only after that.

Title: Label full submissions and point authors to pre-submissions

````markdown
Relates to:
- Closes ropensci/software-review-meta#135
- Closes ropensci/software-review-meta#130
- ropensci-org/buffy#176

---

Full submissions now open with the `0/editorial-team-prep` label, as pre-submissions already open with `0/presubmission`, so editors no longer add it by hand. The template list also tells authors that all submissions should start with a pre-submission enquiry, and that the full-submission templates follow an invitation.

I'll merge after agreeing on the wording with maelle, and after the holiday notice is gone from the templates. After merging I'll check the descriptions in the template list and the label on the next full submission. If something looks wrong I'll revert.
````

## Addendum 2026-12-31: based on `un-pause`, not `main`

The plan was to rebase onto `main` after the 2027-01-04 revert. Instead, the branch was rebased now onto `origin/un-pause`, the revert's branch. Off `main` it conflicted with #838 on the `about:` line of A, D, F and I, and it would have removed the holiday banner from those four templates early. Conflicts were resolved by keeping this branch's wording. The pre-rebase commit `937f6e4` is kept locally as `backup/135-pre-rebase`.
