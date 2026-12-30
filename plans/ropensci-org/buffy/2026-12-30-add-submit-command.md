---
type: Plan
status: draft
description: Issue draft for a buffy command that opens a full submission from a pre-submission, from software-review-meta#132.
---
# Add a submit command to turn a pre-submission into a full submission

This comes from [software-review-meta#132](https://github.com/ropensci/software-review-meta/issues/132). The policy it supports is drafted in [the pre-submission-first plan](../../ropensci/dev_guide/2026-12-30-all-software-must-start-with-a-pre-submission-inquiry.md).

## Issue draft

Repo: `ropensci-org/buffy` · Assignee: `maurolepore`

Title: Add a `submit` command to open a full submission

````markdown
Relates to:
- https://github.com/ropensci/software-review-meta/issues/132#issuecomment-7813544297
- https://github.com/ropensci/software-review-meta/issues/130
- ropensci/dev_guide#N

---

When an editor finds a pre-submission in scope, the author must open a full submission that repeats most of the pre-submission, and then the EiC pings editors. Until both happen, the submission waits on someone.

I'd like the bot to do it in one step, from the pre-submission:

```
@ropensci-review-bot submit
```

It would:

- close the pre-submission
- open a full submission from the pre-submission's data, linking back to it
- add `0/editorial-team-prep`, and `stats` for stats submissions
- ping editors, which adds `editors pinged`

The reverse would help too: a command that converts a full submission into a pre-submission. I do this often by hand.
````
