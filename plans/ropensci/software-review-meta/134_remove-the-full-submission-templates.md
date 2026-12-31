---
type: Plan
status: draft
description: "Issue ropensci/software-review-meta#134: remove the full-submission issue templates once all software starts with a pre-submission inquiry."
---
# Remove the full-submission issue templates

Filed as [ropensci/software-review-meta#134](https://github.com/ropensci/software-review-meta/issues/134), assigned to maurolepore. It is a follow-up to [dev_guide#1082](../dev_guide/1082_all-software-must-start-with-a-pre-submission-inquiry.md) and waits for it, and maybe for [buffy#174](../../ropensci-org/buffy/174_add-submit-command.md).

The full-submission templates today are `A-submit-software-for-review.md`, `D-enviar-software-para-revision.md`, `F-submit-statistical-software-for-review.md`, and `I-Enviar-software-para-revisão.md` in `ropensci/software-review/.github/ISSUE_TEMPLATE/`.

## Issue as filed

Title: Remove the full-submission issue templates

````markdown
Relates to:
- https://github.com/ropensci/software-review-meta/issues/132#issuecomment-7813738780
- ropensci/dev_guide#1082
- ropensci-org/buffy#174

---

Once all software starts with a pre-submission inquiry (ropensci/dev_guide#1082), authors no longer need the full-submission templates. Removing them would make uninvited full submissions impossible. This applies to both standard and stats submissions, in every language.

This is a follow-up: it waits until ropensci/dev_guide#1082 is done, and maybe until ropensci-org/buffy#174 can open the full submission from an approved pre-submission.
````

## Dev guide follow-up

When the full-submission templates go (or buffy opens the full submission), revisit the dev guide's author guide, The Submission Process: "Software is submitted for review by opening a new issue… and filling out the template." [dev_guide#1083](https://github.com/ropensci/dev_guide/pull/1083) keeps it as is, because until then the submission process itself doesn't change; only the step before it does.
