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

All four full-submission templates in `.github/ISSUE_TEMPLATE/` get `labels: "0/editorial-team-prep"`; F needs it too, so buffy can detect every full submission by label. All four get the same `about:` wording (maurolepore's): "Use this template to submit (statistical) software for review after a pre-submission.", with "statistical" only in F. The three pre-submission templates (B, E, J) get one `about:` wording too (maurolepore's): "Use this template to start the process of submitting standard or statistical software for review."

The base is the `about:` text restored on 2027-01-04, when the holiday banner (added in software-review `4c99adf`) is reverted; open the PR after that revert. Spanish and Portuguese wording needs a native-speaker check.

| Template | `about:` after the revert | Proposed `about:` |
| --- | --- | --- |
| A (English) | Use this template to submit software for review | Use this template to submit software for review after a pre-submission. |
| D (Spanish) | Usa esta plantilla para enviar un software a revisar en Español (Experimental) | Usa esta plantilla para enviar un software a revisar en Español (Experimental) después de una consulta previa. |
| I (Portuguese) | Use este modelo para enviar um software para revisão | Use este modelo para enviar um software para revisão depois de uma consulta de pré-submissão. |
| F (stats) | Use this template to submit statistical software for review | Use this template to submit statistical software for review after a pre-submission. |
| B (English, pre-submission) | Not sure your software fits, or submitting a statistical package? Use this template to get a quick response from the editors | Use this template to start the process of submitting standard or statistical software for review. |
| E (Spanish, pre-submission) | ¿Quieres confirmar que tu paquete encaja en una revisión, o quieres enviar un paquete estadistico? Usa esta plantilla para obtener una repuesta por parte del equipo editorial en Español (Experimental) | Usa esta plantilla para iniciar el proceso de envío de software estándar o estadístico para revisión en Español (Experimental). |
| J (Portuguese, pre-submission) | Não tem certeza de que seu software se encaixa ou está enviando um pacote estatístico? Use este modelo para obter uma resposta rápida dos editores | Use este modelo para iniciar o processo de submissão de software padrão ou estatístico para revisão. |

## PR draft

Opened as draft [ropensci/software-review#850](https://github.com/ropensci/software-review/pull/850). Branch `135_label-full-submissions-and-point-to-pre-submissions`, commit `61ca971` (message = this PR draft), pushed to `origin`, based on `un-pause` (`7808a17`, the holiday-banner revert, PR [#838](https://github.com/ropensci/software-review/pull/838), merging on 2027-01-04), so its diff shows only this change. The PR's base is `un-pause`; when #838 merges and `un-pause` is deleted, GitHub retargets it to `main` (the default branch, so the closing keywords apply). Merge only after that.

Title: Label full submissions and point authors to pre-submissions

````markdown
Relates to:
- Closes ropensci/software-review-meta#135
- Closes ropensci/software-review-meta#130
- ropensci-org/buffy#176

---

Full submissions now open with the `0/editorial-team-prep` label, as pre-submissions already open with `0/presubmission`, so editors no longer add it by hand. The template list also tells authors that every submission starts with a pre-submission: the pre-submission templates start the process for standard and statistical software, and the full-submission templates follow one.

I'll merge after agreeing on the wording with maelle, and after the holiday notice is gone from the templates. After merging I'll check the descriptions in the template list and the label on the next full submission. If something looks wrong I'll revert.
````

## Addendum 2026-12-31: based on `un-pause`, not `main`

The plan was to rebase onto `main` after the 2027-01-04 revert. Instead, the branch was rebased now onto `origin/un-pause`, the revert's branch. Off `main` it conflicted with #838 on the `about:` line of A, D, F and I, and it would have removed the holiday banner from those four templates early. Conflicts were resolved by keeping this branch's wording. The pre-rebase commit `937f6e4` is kept locally as `backup/135-pre-rebase`.
