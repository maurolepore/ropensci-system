---
type: Plan
status: stable
---
# Authenticate GitHub API requests in index.qmd (dashboard #71)

Notes for [ropensci-review-tools/dashboard#71](https://github.com/ropensci-review-tools/dashboard/issues/71) and the PR that fixes it.

Merged 2026-12-30 as [PR #73](https://github.com/ropensci-review-tools/dashboard/pull/73), squashed to `d58a13a` on main; #71 closed. The publish run the merge triggered, [52836219671](https://github.com/ropensci-review-tools/dashboard/actions/runs/52836219671), succeeded and logged a rate limit of 5000. The squash kept only the `quarto/index.qmd` change: the version bump to 0.2.3.011 was dropped. Follow-ups: [Keep the last-update footer from failing the publish](./2026-12-30-last-update-never-fails-publish.md) and [Extract the repeated GraphQL issue-pagination loop](./2026-12-30-extract-graphql-pagination.md).

## Issue (filed as #71)

**Title:** Authenticate GitHub API requests in index.qmd

**Body:**

```markdown
Relates to:
- https://github.com/ropensci-review-tools/dashboard/issues/25#issuecomment-8158635474

----

The publish workflow sometimes fails with `HTTP 403 Forbidden` because the `last-update` chunk of `quarto/index.qmd` makes unauthenticated calls to the GitHub API, which hit the anonymous rate limit on shared CI runners.
```

## PR (opened as #73)

**Title:** Authenticate GitHub API requests in index.qmd

**Body:**

```markdown
Relates to:
- Closes #71
- https://github.com/ropensci-review-tools/dashboard/issues/25#issuecomment-8158635474

---

The publish workflow already gives the render step a GitHub token, but the requests behind the "Updated at" footer never sent it. These requests now go through the GitHub client the package uses elsewhere, which sends the token, so GitHub applies the authenticated rate limit instead of the anonymous one.

The render also logs that rate limit to the CI log. With the token set in both runs, it read 60 before this change ([run](https://github.com/ropensci-review-tools/dashboard/actions/runs/52774404720)) and 5000 after it ([run](https://github.com/ropensci-review-tools/dashboard/actions/runs/52774991077)).
```

## Code

Branch `fix-last-update-auth`, opened as [PR #73](https://github.com/ropensci-review-tools/dashboard/pull/73); squash on merge:

| Commit | Change | CI publish run | Logged rate limit |
| --- | --- | --- | --- |
| `294c61e` | Logs the first request's `x-ratelimit-limit` to stderr (red). | [52774404720](https://github.com/ropensci-review-tools/dashboard/actions/runs/52774404720), success | 60 |
| `292bd15` | Moves the log block below the ID lookup, so the heading comment again heads the whole lookup; comment reads "anonymous (60) or authenticated (>60)", naming the workflows request. Local render logs 5000. Not pushed yet. | | |
| `6f434b8` | Removes the duplicate log the merge `67d5d63` produced (`817a8bd`, maurolepore's in-place comment edit, plus `183ca58`, which had moved the block); keeps the in-place block. | | |
| `183ca58` | Fixes the heading comments' grammar and names the workflow ID in the second one. | | |
| `a423311` | Switches to `gh::gh()`; bumps version to 0.2.3.011 (green). | [52774991077](https://github.com/ropensci-review-tools/dashboard/actions/runs/52774991077), success | 5000 |

Both runs had `GITHUB_TOKEN` set on the render step, so the change from 60 to 5000 is the code starting to send it. Next: open the PR from the draft above.

### Re-review of `a423311` (2026-12-30)

No blockers. Findings, by confidence then severity:

| # | Summary | Type | Confidence | Severity |
| --- | --- | --- | --- | --- |
| 1 | PR draft body predates the logging line and the CI evidence. | process | 100% | 30% |
| 2 | `attr (body, "response")` is not in `?gh`'s documented return value; if gh drops it, the log line prints no number (no error). | maintainability | 85% | 20% |
| 3 | Lines 38-39 are 89 and 103 chars; the chunk already has lines over 80 (46, 51), and the style hook does not wrap. | style | 90% | 5% |

## How to verify before merging

From the clone, with `GITHUB_PAT` and `GH_TOKEN` unset (CI sets only `GITHUB_TOKEN`):

- Extract the `last-update` chunk and run it with `GITHUB_TOKEN=$(gh auth token)`: it prints the "Updated at" footer.
- `gh::gh("/rate_limit")$resources$core$limit` is 5000 with only `GITHUB_TOKEN` set, 60 with no token.
- CI wiring: `publish.yaml` sets `GITHUB_TOKEN` on the render step; `gh` is already in `Imports`.

Local render of the page, CI-like (token only in `GITHUB_TOKEN`, empty gh cache), from the clone's `quarto/`:

```sh
env -u GITHUB_PAT -u GH_TOKEN GITHUB_TOKEN=$(gh auth token) R_USER_CACHE_DIR=$(mktemp -d) \
  quarto render index.qmd --output-dir $(mktemp -d) 2>&1 | grep 'rate limit'
```

It logs 5000 on `a423311` and 60 on `294c61e` (2026-12-30). `quarto/_site/` is not gitignored and the render still creates it despite `--output-dir`; remove it afterwards with `rm -rf _site`.

Verified 2026-12-30 on `2c74267`. Next: push the branch to `origin` and open the PR from the draft above.

## Review (2026-12-30)

Is there a token on CI? Yes. Repo secret `MY_GH_TOKEN` exists (updated 2026-12-11) and is valid: the failure-notify step that uses it posted as `ropensci-review-bot` on #25 on 2026-12-30. In run #1205 attempt 1 the render step had `GITHUB_TOKEN: ***`, and `editors.qmd` and `history.qmd`, which call GraphQL (always authenticated), rendered before `index.qmd` failed with the 403. So the PR does fix the anonymous rate limit.

Findings, by confidence then severity:

| # | Summary | Type | Confidence | Severity |
| --- | --- | --- | --- | --- |
| 1 | A cosmetic footer chunk can still fail the whole publish (now on any transient API error, not just the rate limit). | robustness | 95% | 50% |
| 2 | `gh::gh()` (already imported, gh 1.6.1) does auth and clearer errors with no new exported helper, tests or man page. | simplification | 90% | 30% |
| 3 | The 403 is inferred to be the anonymous rate limit; the log shows only `HTTP 403 Forbidden`, not GitHub's message. | correctness | 85% | 40% |
| 4 | `2aeb5f7` has failing tests by design; this breaks bisect unless the PR is squashed. | process | 90% | 15% |
| 5 | Version not bumped; `.hooks/description` asks for it on main, but recent main commits skip it. | convention | 60% | 10% |

The token is not a gap.

### Addendum 2026-12-30: decisions

1. Out of scope here: planned in [Keep the last-update footer from failing the publish](./2026-12-30-last-update-never-fails-publish.md).
2. Done: switched to `gh::gh()`, dropping `gh_api_request()`, its export, man page and tests. No REST pattern left to extract; the repeated GraphQL pagination loop is planned in [Extract the repeated GraphQL issue-pagination loop](./2026-12-30-extract-graphql-pagination.md).
3. Accepted.
4. Squashed now into `2c74267` (old tip `43fe0e8`).
5. Done: version bumped to 0.2.3.011.

### Re-review of `2c74267` (2026-12-30)

No blockers. Checked: no `httr2` use left in `index.qmd`; `gh` 1.6.1 is in `renv.lock`; CI exports no `GITHUB_PAT` (which `gh` reads before `GITHUB_TOKEN`), so `gh` uses `MY_GH_TOKEN`; `quarto render index.qmd` of the commit, with only `GITHUB_TOKEN` set, produces the correct footer.

| # | Summary | Type | Confidence | Severity |
| --- | --- | --- | --- | --- |
| 1 | Not yet exercised on CI itself; the first scheduled publish after merge confirms it. | process | 95% | 20% |
| 2 | Pre-existing: `wf_id` assumes exactly one workflow named like "publish"; 0 or 2 matches make the second call fail, as before. | robustness | 90% | 10% |

### Observing the token on CI (proposal, not committed)

Log the `x-ratelimit-limit` header of the chunk's own first request to stderr, which lands in the CI log but not on the page (`message()` does land on the page): 5000 means GitHub saw that request as authenticated, 60 means anonymous. Read it with `gh run view <id> --repo ropensci-review-tools/dashboard --log | grep 'rate limit'`.

Red (on main's `httr2` code, after `req_perform()`):

```r
cat ("GitHub API rate limit:", httr2::resp_header (resp, "x-ratelimit-limit"), "\n", file = stderr ())
```

Green (on the fix, after the first `gh::gh()` call):

```r
cat ("GitHub API rate limit:", attr (body, "response") [["x-ratelimit-limit"]], "\n", file = stderr ())
```

Locally, both with `GITHUB_TOKEN` set as on CI: red logs 60, green logs 5000.

Rejected: a separate `gh::gh("/rate_limit")` call. It measures gh's auth, not the chunk's requests, so it would read 5000 on main too and cannot go red. gh 1.6 also caches responses through httr2 in `tools::R_user_dir("gh", "cache")`, and a replayed response carries the old headers; CI runners start with that cache empty.

Not fully explained: on maurolepore's Mac, `quarto render` with every token variable, `~/.Renviron` and git credential helpers disabled still sent an `Authorization` header and reported 5000; plain `Rscript` in the same environment reported 60. CI has none of those local credential sources.

## Evidence

- Run #1201 attempt 1 (2026-12-26) and run #1205 (2026-12-30) failed at `index.qmd:31-71 [last-update]` with `HTTP 403 Forbidden`, both on `main` at `f62bf82`.
- Related but separate: the re-run failure of #1201 (attempt 2, "differing number of rows") is fixed on branch `fix-last-update-null-fields`, a different ticket.
