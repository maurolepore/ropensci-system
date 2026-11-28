---
type: Plan
status: draft
---

# Plan: Make "noteworthy" flagging consistent for `files_*` measures (pkgcheck #462)

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Stop suppressing the "noteworthy" flag on `files_*` measures so a value in the upper/lower 5th percentile (e.g. 99.9) is flagged `TRUE`, matching the documented definition and the rest of the percentile table.

**Issue:** <https://github.com/ropensci-review-tools/pkgcheck/issues/462>
**Repo:** `ropensci-review-tools/pkgcheck` (clone: `ropensci-review-tools/pkgcheck/`, branch `main`)
**Related:** wiki concept `percentile-stats` (ropensci-review-tools/pkgcheck-wiki/wiki/concepts/percentile-stats.md); module `stats-percentiles` (ropensci-review-tools/pkgcheck-wiki/wiki/modules/stats-percentiles.md).

## Background

`stats_checks()` (`R/stats-checks.R`) computes a mid-rank percentile for each selected measure against the CRAN-wide `pkgstats` dataset and flags measures below 5% or above 95% as noteworthy. The wiki and the rendered report both state: "Values are flagged as 'noteworthy' when they lie in the upper or lower 5th percentile."

In `fmt_pkgstats_info()` (`R/info-pkgstats.R`, lines 52-54) an extra override exists:

```r
# ignore large numbers of files:
stat_chks$noteworthy [grepl ("^files\\_", stat_chks$measure) &
    stat_chks$percentile > 0.5] <- FALSE
```

This forces `noteworthy = FALSE` for *every* `files_*` measure whose percentile is above 0.5, including those in the upper 5% (percentile > 0.95). Hence a package whose `files_R` sits at the 99.9 percentile is not flagged, contradicting the documented rule. maelle (comment on the issue) traced it to this line and proposed removing the exception.

## Root cause

The override was added to avoid flagging packages that simply have "a large number of files" as noteworthy. But it is far broader than that intent: it suppresses the upper tail for all `files_*` measures, including legitimate extreme values, and is inconsistent with the documented definition of noteworthy. There is no corresponding suppression for other measures, and no documented rationale in the wiki.

## Options

- **A. Remove the exception entirely** (recommended). `files_*` measures then follow the same 5%/95% rule as everything else. Aligns code with docs and with maelle's suggestion. Snapshot impact: none for the existing test fixtures (no `files_*` measure in their tails), so no snapshot churn.
- **B. Refine the exception** (e.g. suppress only when percentile is between 0.5 and 0.95, or only for specific measures). Keeps "large file counts aren't noteworthy" but re-introduces a special case and a magic threshold; harder to explain and test. Rejected unless a concrete reason to keep the suppression emerges.
- **C. Keep the exception and update the docs** to say `files_*` upper-tail values are never noteworthy. Rejected: contradicts the issue author's expectation and the issue title.

## Recommended approach

Option A: delete the three lines (comment + override) from `fmt_pkgstats_info()`. No other code changes. Update the wiki only if a note about the old behavior exists (it does not; the wiki already states the general rule).

## Files to touch

- Modify: `R/info-pkgstats.R` (remove lines 52-54, the `# ignore large numbers of files:` block).
- Tests: none expected to change; existing snapshots (`tests/testthat/_snaps/pkgcheck/checks0.md`, `checks1.md`, `checks-extra.md`) keep the same `files_*` rows because none of those fixtures has a `files_*` measure in the tails. Re-run the suite to confirm.
- Optional: add a regression test that a `files_*` value in the upper tail is flagged `TRUE` (would require a fixture or a unit test on `stats_checks`/`fmt_pkgstats_info`). Not currently exercised; consider adding to lock in the fix.

## Implementation steps

- [ ] **Step 1: Remove the exception.** In `R/info-pkgstats.R`, delete:

```r
    # ignore large numbers of files:
    stat_chks$noteworthy [grepl ("^files\\_", stat_chks$measure) &
        stat_chks$percentile > 0.5] <- FALSE
```

Keep the surrounding lines (`languages <- ...`, `stat_chks$percentile <- 100 * ...`, etc.) untouched.

- [ ] **Step 2: Run the pkgcheck test suite.** `devtools::test()` (or `Rscript -e 'devtools::test()'`). Expected: all pass; snapshots unchanged. If a snapshot diff appears, inspect whether it is a legitimate new flag (only acceptable if a `files_*` measure is genuinely in a tail in that fixture) and accept with `testthat::snapshot_accept()` only after review.

- [ ] **Step 3: Add a regression check (recommended).** `fmt_pkgstats_info()` recomputes the summary internally, so inject an extreme `files_R` by monkey-patching `pkgstats::pkgstats_summary` (verified working: files_R = 1e6 -> percentile 100, noteworthy TRUE). Create `tests/testthat/test-pkgstats-noteworthy.R`:

```r
test_that("files_* measures in the tail are flagged noteworthy (#462)", {
    Sys.setenv(PKGCHECK_TESTS = "true")
    f <- system.file("extdata", "pkgstats_9.9.tar.gz", package = "pkgstats")
    path <- pkgstats::extract_tarball(f)
    s <- pkgstats::pkgstats(path)
    s$path <- path
    orig <- pkgstats::pkgstats_summary
    ns <- asNamespace("pkgstats")
    unlockBinding("pkgstats_summary", ns)
    assign("pkgstats_summary", function(x) {
        r <- orig(x)
        r$files_R <- 1e6
        attr(r, "path") <- x$path
        r
    }, envir = ns)
    on.exit({
        unlockBinding("pkgstats_summary", ns)
        assign("pkgstats_summary", orig, envir = ns)
        lockBinding("pkgstats_summary", ns)
    }, add = TRUE)
    lockBinding("pkgstats_summary", ns)
    out <- pkgcheck:::fmt_pkgstats_info(s)
    row <- out[out$measure == "files_R", ]
    # noteworthy is stored as "TRUE"/"" (character) after fmt_pkgstats_info
    expect_equal(row$noteworthy, "TRUE")
})
```

With the override present this test fails (noteworthy becomes `""`); with it removed it passes.

- [ ] **Step 4: Update NEWS.md** with a one-line entry under the development version: "Fixed: `files_*` measures in the upper/lower 5th percentile are now flagged as noteworthy (previously suppressed)."

- [ ] **Step 5: Commit** (only after user approval of the git mutation):

```bash
git add R/info-pkgstats.R NEWS.md
git commit -m "fix: flag noteworthy files_* measures consistently (#462)"
```

## Verification

- After the change, run `pkgcheck` on a package with a very large number of R files (e.g. one in the upper 5% for `files_R`) and confirm the corresponding row shows `TRUE` in the noteworthy column and that `is_noteworthy` becomes `TRUE`.
- Confirm the rendered report's "noteworthy statistical properties" sentence appears in that case.

## Out of scope

- Changing the 5%/95% threshold or the mid-rank percentile method.
- Re-generating the CRAN-wide `pkgstats` dataset.
- Any change to `stats_checks()` itself.

## Open questions

- Is there any editor-facing reason to keep suppressing "large number of files" that is not captured by the percentile definition? If yes, Option B becomes relevant; otherwise Option A stands. (maelle's comment leans toward removal.)
