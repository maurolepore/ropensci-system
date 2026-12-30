---
type: Plan
status: draft
description: "Issue draft for the pre-submission-first policy that came out of software-review-meta#132, plus the comment that closes #132."
---
# Start every submission as a pre-submission

This comes from [software-review-meta#132](https://github.com/ropensci/software-review-meta/issues/132). The buffy side is drafted in [the submit-command plan](../../ropensci-org/buffy/2026-12-30-add-submit-command.md).

## Issue draft

Repo: `ropensci/software-review-meta`

Title: Start every submission as a pre-submission

````markdown
Relates to:
- https://github.com/ropensci/software-review-meta/issues/132#issuecomment-7752115625
- https://github.com/ropensci/software-review-meta/issues/132#issuecomment-7806185992

---

Today authors can open a full submission directly. In #132 we agreed that every submission should instead start as a pre-submission, as stats submissions already do. An editor then invites the full submission once scope and package structure are settled, so the handling editor gets a package that is ready for review.

This needs a dev guide change and release. I'd like it in place before the next EiC rotation starts on 2027-02-01.

Open questions:

- Should the full-submission template require a link to the pre-submission, with buffy posting a message when it's missing?
- Should buffy check that the linked pre-submission was closed with a given label?
- Should we remove the full-submission template, so uninvited full submissions are impossible?
````

## Comment to close #132

````markdown
Closing in favour of #N (start every submission as a pre-submission) and ropensci-org/buffy#M (a `submit` command). The bot command would add `0/editorial-team-prep` itself, so the template change proposed here is no longer needed. Thanks @maelle and @yabellini!
````
