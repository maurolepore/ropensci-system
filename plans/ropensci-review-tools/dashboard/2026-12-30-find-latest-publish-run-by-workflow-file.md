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

----

To find the latest run of the Quarto Publish workflow, the `last-update` chunk of `quarto/index.qmd` makes two GitHub API requests: one lists all workflows to find the one whose name contains "publish", the other gets that workflow's runs. I expected one request that can match only the publish workflow. If a second workflow's name also contains "publish", the second request fails, and the publish with it:

``` r
wf_names <- c ("Quarto Publish", "Publish preview")
grep ("publish", wf_names, ignore.case = TRUE)
#> [1] 1 2
```
````

## PR draft

**Title:** Find the latest publish run by its workflow file

**Body:**

````markdown
Relates to:
- Closes #N

---

The Quarto Publish workflow now finds its latest run with one GitHub API request instead of two. It names the workflow by its file, so another workflow with "publish" in its name can no longer break the publish.

The "Updated at" footer and the rate-limit log stay the same.

[Before](https://github.com/ropensci-review-tools/dashboard/actions/runs/52836219671/job/163558114385#step:8:288)

```
gh run view 52836219671 --repo ropensci-review-tools/dashboard --log | grep "rate limit"
quarto-build-deploy	Render and Publish	2026-12-30T20:45:38.4123002Z ^[[31mGitHub API rate limit: 5000
```

[After](TODO: job URL with #step:8:LINE of the run dispatched on this branch)

```
gh run view <run-id> --repo ropensci-review-tools/dashboard --log | grep "rate limit"
TODO: output
```

I'll merge after review, then check the publish triggered by the merge to main. If something fails I can always revert.
````

The "After" evidence needs a publish run dispatched on the pushed branch, which deploys to the live site.

## Code

Local branch `use-publish-workflow-file` in the dashboard clone (not pushed): commit `2d06cb2`, changing only `quarto/index.qmd`.

`$workflow_runs` drops the response's attributes, so the chunk keeps the whole response in `resp` long enough to log the rate limit, then extracts the runs.

## Verify

- Local render (recipe in [#71](./71_authenticate-github-api-requests.md#how-to-verify-before-merging)) of `main` and of the branch: identical footer, linking to run 52836219671; both log a rate limit of 5000 (2026-12-30).
- With two matching names, the current code fails: `gh::gh()` stops with "the condition has length > 1" when given two endpoints.
- Coupling: the chunk now depends on the file being named `publish.yaml` instead of the workflow's display name containing "publish".
