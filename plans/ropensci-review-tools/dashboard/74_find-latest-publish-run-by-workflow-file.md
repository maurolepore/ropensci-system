---
type: Plan
status: draft
---
# Find the latest publish run by its workflow file

Notes for [ropensci-review-tools/dashboard#74](https://github.com/ropensci-review-tools/dashboard/issues/74) and the PR that fixes it: issue and PR drafts for a simplification of the `last-update` chunk of `quarto/index.qmd`, found while working on [dashboard #71](./71_authenticate-github-api-requests.md). Separate from [Keep the last-update footer from failing the publish](./2026-12-30-last-update-never-fails-publish.md), which wraps the same chunk in `tryCatch()`.

## Issue (filed as #74)

**Title:** Find the latest publish run by its workflow file

**Body:**

````markdown
Relates to:
- https://github.com/ropensci-review-tools/dashboard/blob/d58a13a/quarto/index.qmd#L34-L45
- https://github.com/ropensci-review-tools/dashboard/pull/73

----

To find the latest run of the Quarto Publish workflow, the `last-update` chunk of `quarto/index.qmd` makes two GitHub API requests: one lists all workflows to find the one whose name contains "publish", the other gets that workflow's runs. I expected one request that can match only the publish workflow. If a second workflow's name also contains "publish", the code builds two URLs for a request that takes one, so the request fails and the workflow Quarto Publish also fails:

``` r
wfdat <- data.frame (id = c (89694777, 1), name = c ("Quarto Publish", "Break Publish"))
wf_id <- wfdat$id [grep ("publish", wfdat$name, ignore.case = TRUE)]
paste0 ("/repos/ropensci-review-tools/dashboard/actions/workflows/", wf_id, "/runs")
#> [1] "/repos/ropensci-review-tools/dashboard/actions/workflows/89694777/runs"
#> [2] "/repos/ropensci-review-tools/dashboard/actions/workflows/1/runs"
```
````

## PR draft

**Title:** Find the latest publish run by its workflow file

**Body:**

````markdown
Relates to:
- Closes #74

---

The Quarto Publish workflow now finds its latest run with one GitHub API request instead of two. It names the workflow by its file, so another workflow with "publish" in its name can no longer break the publish.

The API returns the latest Quarto Publish run when asked by file name:

```
gh api 'repos/ropensci-review-tools/dashboard/actions/workflows/publish.yaml/runs?per_page=1' --jq '.workflow_runs[0] | "\(.name) \(.html_url)"'
Quarto Publish https://github.com/ropensci-review-tools/dashboard/actions/runs/52836219671
```

I'll merge after review, then check the publish triggered by the merge to main. If something fails I can always revert.
````

The rate-limit log is out of scope here: it only moves to the remaining request, which the diff shows.

## Code

Local branch `74_find-latest-publish-run-by-workflow-file` in the dashboard clone (not pushed): commit `dac23a8`, changing only `quarto/index.qmd`.

`$workflow_runs` drops the response's attributes, so the chunk keeps the whole response in `resp` long enough to log the rate limit, then extracts the runs.

## Verify

- Local render (recipe in [#71](./71_authenticate-github-api-requests.md#how-to-verify-before-merging)) of `main` and of the branch: identical footer, linking to run 52836219671; both log a rate limit of 5000 (2026-12-30).
- With two matching names, the current code fails: `gh::gh()` stops with "the condition has length > 1" when given two endpoints.
- Coupling: the chunk now depends on the file being named `publish.yaml` instead of the workflow's display name containing "publish".
