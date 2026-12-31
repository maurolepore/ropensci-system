---
type: Plan
status: draft
description: "Issue ropensci/dev_guide#1082: require a pre-submission inquiry for all software, from software-review-meta#132, plus the comment that closed #132."
---
# All software must start with a pre-submission inquiry

Filed as [ropensci/dev_guide#1082](https://github.com/ropensci/dev_guide/issues/1082), assigned to maurolepore. It comes from [software-review-meta#132](https://github.com/ropensci/software-review-meta/issues/132). Related: [the buffy submit command](../../ropensci-org/buffy/174_add-submit-command.md) and [the follow-up to remove the full-submission templates](../software-review-meta/134_remove-the-full-submission-templates.md).

The title reuses the dev guide's own wording. The author guide's Scope section (`softwarereview_author.Rmd`, "Planning a Submission") already says "Statistical software *must* also start with a pre-submission inquiry." under the stats bullet; the fix would lift that sentence to apply to all software. The editor guide (`softwarereview_editor.Rmd`) already covers the EiC inviting a full submission once a pre-submission is in good shape.

## Issue as filed

Title: All software must start with a pre-submission inquiry

````markdown
Today authors can open a full submission directly. In ropensci/software-review-meta#132 we agreed that every submission should instead start as a pre-submission, as stats submissions already do. An editor then invites the full submission once scope and package structure are settled, so the handling editor gets a package that is ready for review.
````

## Comment that closed #132

[Posted](https://github.com/ropensci/software-review-meta/issues/132#issuecomment-8238585211); #132 is closed. GitHub expands each `- org/repo#N` list item into the issue title.

````markdown
I'll follow up here:

- ropensci/dev_guide#1082
- ropensci-org/buffy#174
- ropensci/software-review-meta#134

Closing
````

## Changes for the PR (to ropensci/dev_guide)

Each English change comes with its Spanish and Portuguese counterpart in the same PR, as in recent PRs (e.g. #1078). Spanish and Portuguese wording needs a native-speaker check. Dropping the label step from the editor guide depends on [software-review#850](https://github.com/ropensci/software-review/pull/850), whose full-submission templates add the label, so merge this PR after that one.

| Where | Today | Proposed |
| --- | --- | --- |
| `softwarereview_author`, Scope | "If you are unsure whether a package meets our criteria, feel free to open an issue as a pre-submission inquiry…" (under the policies bullet); "Statistical software *must* also start with a pre-submission inquiry." (under the stats bullet) | Drop both; add a top-level bullet after the policies bullet: "All software *must* start with a pre-submission inquiry. Once the editors agree that your package is in scope, they will invite you to open a full submission." |
| `softwarereview_author`, The Submission Process | "Software is submitted for review by [opening a new issue](…) in the software review repository and filling out the template." | "Software is submitted for review in two steps, each by [opening a new issue](…) in the software review repository and filling out its template: first a pre-submission inquiry, then a full submission when the editors invite you to open one." |
| `softwarereview_policies`, Aims and Scope | "If you are unsure whether your package fits into one of the general or statistical categories, please open an issue as a pre-submission inquiry ([**Examples**](…))." | "Every package starts with a pre-submission inquiry, where the editors decide whether it fits into one of the general or statistical categories ([**Examples**](…))." |
| `softwarereview_editor`, Initial EiC duties for full submissions | "Initially tag each new full submission with `0/editorial-team-prep`" | Drop the bullet. The templates add the label, and the guide documents automatic labels only as side effects of an editor's action (e.g. "This will also add the tag `1/editor-checks`"); it never mentions the `0/presubmission` label that the pre-submission templates add. |

Spanish (`.es.Rmd`), same places:

- Scope: drop "Si no sabes si un paquete cumple con nuestros criterios…" and "Software estadístico *debe* comenzar también…"; add "Todo el software *debe* comenzar con una consulta previa a la presentación. Cuando el equipo editorial confirme que tu paquete está dentro del alcance, te invitará a abrir un envío completo."
- Submission process: "La presentación a revisión tiene dos pasos, y en cada uno tienes que [abrir un nuevo *issue*](…) en el repositorio de revisión de software y completar su plantilla: primero una consulta previa a la presentación y luego, cuando el equipo editorial te invite, un envío completo."
- Policies: "Todo paquete comienza con una consulta previa a la presentación, en la que el equipo editorial decide si encaja en una de las categorías generales o estadísticas ([**Ejemplos**](…))." This also fixes today's "Si te queda claro", which says the opposite of the English.
- Editor: drop "Etiqueta inicialmente cada nuevo envío completo con ` 0/editorial-team-prep`".

Portuguese (`.pt.Rmd`), same places:

- Scope: drop "Caso não tenha certeza se um pacote atende…" and "O software estatístico também *deve* começar…"; add "Todo software *deve* começar com uma consulta de pré-submissão. Quando a equipe editorial confirmar que o seu pacote está no escopo, ela convidará você a abrir uma submissão completa."
- Submission process: "A submissão para revisão tem duas etapas, e em cada uma você deve [abrir uma nova _issue_](…) no repositório de revisão do software e preencher o seu modelo: primeiro uma consulta de pré-submissão e depois, quando a equipe editorial convidar você, uma submissão completa."
- Policies: "Todo pacote começa com uma consulta de pré-submissão, na qual a equipe editorial decide se ele se encaixa em uma das categorias citadas ([**Exemplos**](…))."
- Editor: drop "Inicialmente, marque cada novo envio completo com ` 0/editorial-team-prep`".

Left as is: the policies' experimental-scope line ("please open a pre-submission inquiry if you are interested…") still holds, and the editor guide already covers inviting a full submission and closing the pre-submission.

Open question: should the editor guide say what the EiC does when an author opens a full submission without a pre-submission (today maurolepore converts it with `ro-learn-full-to-pre-submission-conversion`)?

## PR draft

Opened as draft [ropensci/dev_guide#1083](https://github.com/ropensci/dev_guide/pull/1083), targeting `main`, assigned to maurolepore. Branch `1082_all-software-must-start-with-a-pre-submission-inquiry` from `main` (`dd808bc`), local commit `7a5783d` (message = this PR draft); `origin` (ropensci/dev_guide) still has `b6e92e2`.

Title: Start all submissions with a pre-submission inquiry

````markdown
Relates to:
- Closes #1082
- Merge after ropensci/software-review#850
````

## Addendum 2026-12-31: wording after review

The branch departs from the change table above after three review passes (clarity and location, per `ro-learn-writing` and `ro-learn-proofreading`). The branch is the source of truth; in English:

- Author guide heading: "Planning a Pre-Submission Inquiry and a Full Submission" (anchor kept), since the pre-submission is no longer an alternative.
- Author guide, Scope: "All submissions start with a pre-submission inquiry, in which the editors discuss whether your package is in scope." The "If you are unsure whether a package meets our criteria…" sub-bullet stays (maurolepore: unsure authors may not know a pre-submission is what to open). No "must": maurolepore's call, kinder and shorter. The invitation moved out of Scope to avoid saying it twice.
- Author guide, The Submission Process: unchanged ("Software is submitted for review by opening a new issue… and filling out the template."). The process itself is the same; what changed is the step before it. Revisit with [software-review-meta#134](../software-review-meta/134_remove-the-full-submission-templates.md).
- Policies: "All submissions start with a pre-submission inquiry, in which the editors decide whether the package fits into one of the general or statistical categories (Examples)."
- Editor guide: the `0/editorial-team-prep` bullet is dropped, as planned.
- Also fixed: "Consult our policies see if" (missing "to"); Spanish "ente" for "entre" next to the changed submission line.

Spanish and Portuguese follow the same structure ("Todos los envíos comienzan…", "Todas as submissões começam…") and still need a native-speaker check.

Not changed, flagged: the editor guide's "Look over submissions in `0/presubmission` and `1/editorial-team-prep`" (all three languages; Spanish says `0/editorial-team-prep`) names a label that doesn't exist in ropensci/software-review, which has only `0/editorial-team-prep`.

## Addendum 2026-12-31: typo fixes moved to #1084

The two "Also fixed" typos above touched lines this PR would not otherwise change, so they moved to [ropensci/dev_guide#1084](https://github.com/ropensci/dev_guide/pull/1084) ([plan](1084_fix-two-typos-in-the-author-guide.md)). #1083's single commit was amended without them and force-pushed.

## Addendum 2026-12-31: "discuss", not "decide"

The policies sentence now says the editors "discuss" (Spanish and Portuguese "discute") whether the package fits, matching the author guide in all three languages (maurolepore's preference). Amended into #1083's single commit and force-pushed.
