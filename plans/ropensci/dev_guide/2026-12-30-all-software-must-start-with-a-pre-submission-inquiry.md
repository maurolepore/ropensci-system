---
type: Plan
status: draft
description: "Issue draft to require a pre-submission inquiry for all software, from software-review-meta#132, plus the comment that closes #132."
---
# All software must start with a pre-submission inquiry

This comes from [software-review-meta#132](https://github.com/ropensci/software-review-meta/issues/132). Related drafts: [the buffy submit command](../../ropensci-org/buffy/2026-12-30-add-submit-command.md) and [the follow-up to remove the full-submission templates](../software-review-meta/2026-12-30-remove-the-full-submission-templates.md).

The title reuses the dev guide's own wording. The author guide's Scope section (`softwarereview_author.Rmd`, "Planning a Submission") already says "Statistical software *must* also start with a pre-submission inquiry." under the stats bullet; the fix would lift that sentence to apply to all software. The editor guide (`softwarereview_editor.Rmd`) already covers the EiC inviting a full submission once a pre-submission is in good shape.

## Issue draft

Repo: `ropensci/dev_guide` · Assignee: `maurolepore`

Title: All software must start with a pre-submission inquiry

````markdown
Today authors can open a full submission directly. In ropensci/software-review-meta#132 we agreed that every submission should instead start as a pre-submission, as stats submissions already do. An editor then invites the full submission once scope and package structure are settled, so the handling editor gets a package that is ready for review.
````

## Comment to close #132

GitHub expands each `- org/repo#N` list item into the issue title.

````markdown
I'll follow up here:

- ropensci/dev_guide#N
- ropensci-org/buffy#M
- ropensci/software-review-meta#K

Closing
````
