---
type: Plan
status: draft
---
# Extract the repeated GraphQL issue-pagination loop

Three functions page through `ropensci/software-review` issues with the same cursor loop around `gh::gh_gql()`. Extracting it gives one place to change paging, retries or error handling. Found while reviewing [dashboard #71](./71_authenticate-github-api-requests.md); no issue filed yet; rename to `<number>_<slug>.md` once it is.

## Instances (all must be updated)

| File | Loop |
| --- | --- |
| `R/reviews.R` | lines 11-36: `has_next_page`/`end_cursor` over `dat$data$repository$issues` |
| `R/review-history.R` | lines 17-37: same |
| `R/editors.R` | lines 19-37: same |

Not instances: `R/editors-team.R:52` (single `gh::gh_gql()` call, no paging) and the REST call in `quarto/index.qmd` (single page, `per_page = 10`).

Before starting, re-run `grep -rn has_next_page R/` in the clone to catch new instances.

## Approach

An internal (`@noRd`) helper that takes a query-builder function and returns the list of issue `edges` across pages; each caller keeps its own per-edge extraction. Behavior must not change.

## Verify

- Existing test suite passes unchanged.
- For each caller, output on live data is identical before and after (compare with `identical()` on a saved result).
