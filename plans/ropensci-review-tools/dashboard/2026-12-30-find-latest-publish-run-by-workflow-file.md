---
type: Plan
status: draft
---
# Find the latest publish run by its workflow file

Issue and PR drafts for a simplification of the `last-update` chunk of `quarto/index.qmd`, found while working on [dashboard #71](./71_authenticate-github-api-requests.md). Separate from [Keep the last-update footer from failing the publish](./2026-12-30-last-update-never-fails-publish.md), which wraps the same chunk in `tryCatch()`.

## Issue draft

**Title:** Find the latest publish run by its workflow file

**Body:**

````markdown
Relates to:
- https://github.com/ropensci-review-tools/dashboard/blob/d58a13a/quarto/index.qmd#L34-L45
- https://github.com/ropensci-review-tools/dashboard/pull/73

---

I expected the "Updated at" footer to find the latest publish run with one request that can only match the publish workflow.

Instead, it first lists all workflows and keeps every one whose name contains "publish", then asks for that workflow's runs. A second workflow with "publish" in its name makes the second request fail, and the whole publish with it:

``` r
wf_names <- c ("Quarto Publish", "Publish preview")
grep ("publish", wf_names, ignore.case = TRUE)
#> [1] 1 2
```
````

## PR draft

**Title:** Find the latest publish run by its workflow file

**Body:**

```markdown
Relates to:
- Closes #N

---

GitHub's API accepts a workflow's file name wherever it takes the workflow's ID. The footer now asks for the publish workflow's runs by its file name, so one request replaces two and can match only that workflow.
```

## Code

Local branch `use-publish-workflow-file` in the dashboard clone (not pushed): commit `2d06cb2`, changing only `quarto/index.qmd`.

`$workflow_runs` drops the response's attributes, so the chunk keeps the whole response in `resp` long enough to log the rate limit, then extracts the runs.

## Verify

- Local render (recipe in [#71](./71_authenticate-github-api-requests.md#how-to-verify-before-merging)) of `main` and of the branch: identical footer, linking to run 52836219671; both log a rate limit of 5000 (2026-12-30).
- With two matching names, the current code fails: `gh::gh()` stops with "the condition has length > 1" when given two endpoints.
- Coupling: the chunk now depends on the file being named `publish.yaml` instead of the workflow's display name containing "publish".
