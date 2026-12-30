---
type: Plan
status: draft
---
# Keep the last-update footer from failing the publish

Follow-up to [dashboard #71](./71_authenticate-github-api-requests.md). The `last-update` chunk of `quarto/index.qmd` only prints the "Updated at" footer, yet any error in it halts the render and so the whole publish. Authenticating removed the rate-limit cause, not other transient API errors. No issue filed yet; rename to `<number>_<slug>.md` once it is.

## Approach

Wrap the chunk's API calls and table building in `tryCatch()`; on error, print nothing (or a plain "Last update unavailable") and emit a `warning()` so the cause still shows in the CI log. The publish then fails only on the pages that carry the data.

Keep it as small as #71: base R, same chunk, no new helper.

Simplifying the chunk to one request was proposed and dropped in [Find the latest publish run by its workflow file](74_find-latest-publish-run-by-workflow-file.md); build on the chunk as it is on `main`.

## Verify

- Render `index.qmd` locally with a valid token: footer unchanged.
- Render with an invalid token (`GITHUB_TOKEN=bad`, so `gh::gh()` errors): render completes, footer omitted, warning in the output.

## Open questions

- Footer text on failure: nothing, or a placeholder?
- Should the warning reach the failure-notify step on #25? Today that step runs only when the job fails.
