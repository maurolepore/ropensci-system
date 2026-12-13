---
type: Plan
status: draft
---

# Fix yaml_space() so a later '---' does not break check package (roreviewapi #145)

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make `@ropensci-review-bot check package` accept submission templates that contain a markdown horizontal rule (`---`) after the YAML header, by fixing `roreviewapi:::yaml_space()` to inspect only the first `---`.

**Architecture:** `yaml_space()` gathers every `---` line in the issue body, then subtracts that vector from the blank-line positions before the first `---`; R's vector recycling makes the result depend on how many `---` lines exist anywhere. The fix scopes the check to the first `---` and the line immediately before it. One internal function, one small test file, no API or bot-config change.

**Tech Stack:** R, testthat 3, base R only (`grep()`, `nzchar()`, `gsub()`).

**Spec:** [ropensci-review-tools/roreviewapi#145](https://github.com/ropensci-review-tools/roreviewapi/issues/145).
**Original report:** [ropensci/software-review-meta#129](https://github.com/ropensci/software-review-meta/issues/129) (moved to #145); observed on [ropensci/software-review#844](https://github.com/ropensci/software-review/issues/844).
**Repo:** `ropensci-review-tools/roreviewapi` — both the issue and the code fix live here (clone: `ropensci-review-tools/roreviewapi/`).

## Reflection

- The error text ("must have space before closing '---'") was accurate about the header and wrong about the cause: there **is** a blank line before the header's `---`.
- The symptom followed an irrelevant edit — deleting a `---` near the Appendix — which is the signature of a parser reading beyond the header, not of a malformed header.
- The check is a hard gate: `check_issue_template()` returns early with `proceed_with_checks = FALSE` (`R/gh-issue.R:14-18`), so a cosmetic markdown line suppresses the entire editor check.
- The function's own comment states the correct rule ("an `empty` just before `yaml_close`", `R/gh-issue.R:127-128`), but `min(yaml_close - empty) == 1L` only satisfies it by accident, when exactly one `---` exists.
- `R/gh-issue.R:13-14` computes `yaml_space_check` and never uses it, then calls `yaml_space()` again; remove that dead call in the same fix.

## Root Cause

`R/gh-issue.R:117-129`:

`yaml_close <- grep("^---$", body)` matches **every** `---` line, including markdown horizontal rules. `head <- body[seq_len(min(yaml_close))]` and `empty <- which(!nzchar(head))` find blank lines only up to the **first** `---`. The last line subtracts vectors of different lengths, and R recycles the shorter one. On the real body of issue #844:

- Original: `yaml_close = c(8, 262)`, `empty = c(1, 7)` → `c(7, 255)` → `min = 7` → `FALSE` → error.
- After the editor removed the later `---`: `yaml_close = c(8)` recycled to `c(8, 8)` → `c(7, 1)` → `min = 1` → `TRUE` → works.

## Global Constraints

- Implementation happens in the roreviewapi clone, on the branch already checked out; do not switch branches. This plan itself does not touch the clone.
- Run all R commands from the clone root; the regression test must be offline, with no GitHub API call and no `RRT_TEST_ALL` gate (unlike the existing test at `tests/testthat/test-gh-issue.R:1-12`).
- Change only `yaml_space()` and the removal of the unused `yaml_space_check` assignment. Do not touch buffy, the submission template, or the `editorcheck` endpoint.
- No new dependencies; no git mutations (commit, branch, push) without explicit user approval. Agent-authored commits must include the executing agent's `Co-Authored-By` trailer.

## Review Focus

- A later `---` anywhere in the body must not change the verdict on a header that already has its blank line — pinned by Task 1's regression test.
- The issue's shape (a leading blank line **and** another blank immediately before the header `---`) must still pass — pinned by the same regression test, whose input is the reprex's minimal body.
- CRLF line endings: keep `body <- gsub("\\r$", "", body)` so a Windows-authored body is still accepted — pinned by Task 1's CRLF test.
- Existing rejections must not soften: no blank immediately before the first `---`, and no `---` at all, both stay `FALSE` — pinned by Task 1's two characterization tests.

## Reprex and failing test

The reprex was iterated three times against the [reprex do's and don'ts](https://reprex.tidyverse.org/articles/reprex-dos-and-donts.html):

1. Verbatim copy of `yaml_space()` — reproduced the bug, but included `gsub()` and the empty-vector guard, neither of which is needed to see the fault.
2. Trimmed to the buggy core — same result with four lines instead of eight; kept the function name so the test can call it directly.
3. Final version below — two named inputs that differ only by one later `---`, real output as `#>` comments (still copy-paste runnable), no files, no options, no workspace changes, no masking of base functions, no packages beyond base R (so no session info needed). Ran as-is under R 4.6.2.

Final reprex:

```r
# Core of yaml_space() from roreviewapi/R/gh-issue.R:121-128
yaml_space <- function(body) {
    close <- grep("^---$", body)
    empty <- which(!nzchar(body[seq_len(min(close))]))
    min(close - empty) == 1L
}

# A valid template: blank line immediately before the YAML '---'
valid <- c("", "", "---", "text")
# The same header, with one markdown horizontal rule later in the body
later_hr <- c(valid, "text", "---")

yaml_space(valid)
#> [1] TRUE
yaml_space(later_hr)
#> [1] FALSE
```

The only difference between the two inputs is the trailing `---`. The header is identical and valid in both, so the second `FALSE` is the bug.

Test based on that reprex (the exact test in Task 1, Step 1):

```r
test_that("a later markdown '---' does not invalidate the YAML header", {
    expect_true(yaml_space(c("", "", "---", "text", "---")))
})
```

Verified RED against the real source by sourcing `ropensci-review-tools/roreviewapi/R/gh-issue.R` and running that test:

```text
Error: a later markdown '---' does not invalidate the YAML header
Expected yaml_space(c("", "", "---", "text", "---")) to be TRUE.
Differences: actual: FALSE, expected: TRUE
```

---

### Task 1: Fix `yaml_space()` and pin the behavior

**Files:**

- Modify: `ropensci-review-tools/roreviewapi/tests/testthat/test-gh-issue.R` (append the tests below).
- Modify: `ropensci-review-tools/roreviewapi/R/gh-issue.R:13-14` and `:117-129`.

**Interfaces:**

- Consumes: `yaml_space(body)` — internal function taking a character vector of issue-body lines, returning a scalar logical; called by `check_issue_template()` at `R/gh-issue.R:14`.
- Produces: same signature and return type, with the verdict depending only on the line immediately preceding the **first** `---`.

- [ ] **Step 1: Write the failing regression test**

Append to `tests/testthat/test-gh-issue.R`, outside the existing `test_all` gate:

```r
test_that("a later markdown '---' does not invalidate the YAML header", {
    expect_true(yaml_space(c("", "", "---", "text", "---")))
})
```

- [ ] **Step 2: Run the test and verify it fails for the right reason**

Run (from the clone root): `Rscript -e 'source("R/gh-issue.R"); testthat::test_that("a later markdown --- does not invalidate the YAML header", { expect_true(yaml_space(c("", "", "---", "text", "---"))) })'`

Expected: FAIL — `Expected ... to be TRUE`, `actual: FALSE`, `expected: TRUE`. (Observed verbatim when preparing this plan.)

- [ ] **Step 3: Add the characterization tests, then implement the fix**

Add three more tests in the same file, each one assertion:

```r
test_that("yaml_space accepts CRLF line endings", {
    expect_true(yaml_space(c("", "", "---\r", "text\r", "---\r")))
})

test_that("yaml_space rejects a header with no blank line before '---'", {
    expect_false(yaml_space(c("a", "---", "b")))
})

test_that("yaml_space rejects a body with no '---' at all", {
    expect_false(yaml_space(c("a", "b")))
})
```

Then replace the body of `yaml_space()` at `R/gh-issue.R:117-129` with:

```r
yaml_space <- function (body) {

    body <- gsub ("\\r$", "", body)
    yaml_close <- grep ("^\\-\\-\\-$", body)
    if (length (yaml_close) == 0L) {
        return (FALSE)
    }
    close <- yaml_close [1L]
    close > 1L && !nzchar (body [close - 1L])
}
```

And delete the unused `yaml_space_check <- yaml_space (x)` line at `:13`, leaving the `if (!yaml_space (x))` guard at `:14` unchanged.

- [ ] **Step 4: Run the tests and verify they pass**

Run: `Rscript -e 'source("R/gh-issue.R"); testthat::test_file("tests/testthat/test-gh-issue.R")'`

Expected: all four new tests PASS; the pre-existing tests are skipped without `RRT_TEST_ALL=true`. Verify against the real issue body too: `yaml_space()` must return `TRUE` for the current (edited) body of issue #844 **and** for the original body with the extra `---` restored before the Appendix heading.

- [ ] **Step 5: Run the full suite**

Run: `Rscript -e 'devtools::test()'` (or the repo's documented test command).

Expected: no new failures. Report any pre-existing failure by name.

- [ ] **Step 6: Commit (only after the user approves the git mutation)**

```bash
git add R/gh-issue.R tests/testthat/test-gh-issue.R
git commit -m "fix yaml_space: ignore '---' lines after the YAML header (#145)"
```

## Addendum (2026-12-13)

Re-indexed from `plans/ropensci/software-review-meta/129_fix-yaml-space.md` to this path after the bug report was moved from [software-review-meta#129](https://github.com/ropensci/software-review-meta/issues/129) to [roreviewapi#145](https://github.com/ropensci-review-tools/roreviewapi/issues/145). The task design is unchanged.
