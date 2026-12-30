---
type: Plan
status: draft
---
# Find the latest publish run by its workflow file

Notes for [ropensci-review-tools/dashboard#74](https://github.com/ropensci-review-tools/dashboard/issues/74) and the PR that fixes it, [#75](https://github.com/ropensci-review-tools/dashboard/pull/75): issue and PR drafts for a simplification of the `last-update` chunk of `quarto/index.qmd`, found while working on [dashboard #71](./71_authenticate-github-api-requests.md). Separate from [Keep the last-update footer from failing the publish](./2026-12-30-last-update-never-fails-publish.md), which wraps the same chunk in `tryCatch()`.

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

## PR body (posted to #75)

**Title:** Find the latest publish run by its workflow file-name

**Body:**

````markdown
- Closes #74

---

The Quarto Publish workflow now finds its latest run with one GitHub API request instead of two, and by the workflow file-name instead of matching the word "publish", which could match more than one workflow. With two matches `gh::gh()` gets two endpoints and stops, so the publish fails.

The trade-off: the chunk now depends on the file being named `.github/workflows/publish.yaml` instead of the workflow's display name containing "publish". Before, renaming the display name broke the chunk with a 404; now renaming the file does. The fragility moves; it doesn't grow.

Verified with a local render of `main` and of this branch: both give the same footer, linking to run 52836219671, and both log a rate limit of 5000. The API returns that run when asked by file-name:

```
gh api 'repos/ropensci-review-tools/dashboard/actions/workflows/publish.yaml/runs?per_page=1' --jq '.workflow_runs[0] | "\(.name) \(.html_url)"'
Quarto Publish https://github.com/ropensci-review-tools/dashboard/actions/runs/52836219671
```

CI on this PR doesn't render `quarto/`, so after merging I'll check the publish run it triggers, and revert if it fails.
````

## Code

Branch `74_find-latest-publish-run-by-workflow-file` in the dashboard clone, pushed and open as draft PR #75: commit `15cdae2`, changing only `quarto/index.qmd`.

`$workflow_runs` drops the response's attributes, so the chunk keeps the whole response in `resp` long enough to log the rate limit, then extracts the runs.

## Verify

- Local render (recipe in [#71](./71_authenticate-github-api-requests.md#how-to-verify-before-merging)) of `main` and of the branch: identical footer, linking to run 52836219671; both log a rate limit of 5000 (2026-12-30).
- With two matching names, the current code fails: `gh::gh()` stops with "the condition has length > 1" when given two endpoints.
- CI gives no evidence: `.Rbuildignore` excludes `^quarto*`, so R-CMD-check and test-coverage never render the chunk. Dispatching Quarto Publish from the branch would test it, but it deploys the branch to `gh-pages`; the local render covers the same ground, so check the publish run after merge instead.
- Out of scope: the runs request is not filtered by branch, so the footer can link a `workflow_dispatch` run from a feature branch. That run did deploy, so the link is arguably right; behavior is unchanged by this PR.

## Addendum 2026-12-30: review of #75

A review of PR #75 found the code correct and changed:

- The code comment above the request now names the file (`.github/workflows/publish.yaml`) instead of saying "named by its file"; uncommitted in the clone on top of `15cdae2`.
- The PR draft above adds what the posted body lacks: the failure it fixes, the file-name coupling trade-off, the verification, and the post-merge check.
- The PR and commit titles keep "file-name"; rewording the pushed commit would need a force-push for a cosmetic gain.

## Addendum 2026-12-30: closed, won't implement

maurolepore closed [PR #75](https://github.com/ropensci-review-tools/dashboard/pull/75#issuecomment-8235692846) and issue #74 as not planned: the change moves the fragility from the display name to the file name rather than removing it, so it is not a clear improvement. The uncommitted code-comment change was discarded.

Open question for a possible future issue: the footer picks the newest-*created* run, so a re-run of an older run links to another run and shows an earlier time; it also redeploys the old commit's code. The commented-out `max(updated_at)` line would pick the re-run, if it is among the 10 runs fetched.
