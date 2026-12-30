---
type: Plan
status: draft
description: "Issue ropensci-org/buffy#174: a command that opens a full submission from a pre-submission, from software-review-meta#132."
---
# Add a submit command to turn a pre-submission into a full submission

Filed as [ropensci-org/buffy#174](https://github.com/ropensci-org/buffy/issues/174), assigned to maurolepore. It comes from [software-review-meta#132](https://github.com/ropensci/software-review-meta/issues/132). The policy it supports: [dev_guide#1082](../../ropensci/dev_guide/1082_all-software-must-start-with-a-pre-submission-inquiry.md).

## Issue as filed

Title: Add a `submit` command to open a full submission

````markdown
Relates to:
- https://github.com/ropensci/software-review-meta/issues/132#issuecomment-7813544297
- https://github.com/ropensci/software-review-meta/issues/130
- ropensci/dev_guide#1082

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
