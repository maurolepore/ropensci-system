---
type: Plan
status: draft
---

# Plan: Show "GitHub Workflow Results" only once (pkgcheck #464)

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Render `**GitHub Workflow Results**` once, on its own line above the CI workflow table, without changing the table contents or the existing CI output interface.

**Architecture:** Keep `output_pkgchk_ci()` and its `list(msg_pre, obj, msg_post)` interface unchanged. Construct `msg_post` by concatenating separate character-vector elements rather than vectorising `paste0()` over the table rows. Pin the behavior with an offline unit test, then refresh the affected report snapshots.

**Tech Stack:** R, testthat 3, `knitr::kable()`, testthat file snapshots.

**Spec:** <https://github.com/ropensci-review-tools/pkgcheck/issues/464>
**Repo:** `ropensci-review-tools/pkgcheck` (clone: `ropensci-review-tools/pkgcheck/`; use the branch already checked out by the user).
**Related:** Regressing commit <https://github.com/ropensci-review-tools/pkgcheck/commit/911ab833794bec93d4284e86f8dd0e6a80aaa516>; overlapping PR <https://github.com/ropensci-review-tools/pkgcheck/pull/461>.

## Global Constraints

- Run all R commands from the `pkgcheck` clone root.
- Change only the construction of `out$print$msg_post`; do not alter workflow selection, pass/fail logic, badges, section numbering, or `knitr::kable()` formatting.
- Keep the regression test offline and independent of `RRT_TEST_ALL` so it runs in the default suite.
- Do not create or switch branches. Do not commit without the user's explicit approval; agent-authored commits must include the executing agent's `Co-Authored-By` trailer.
- PR #461 already contains the same one-line `paste0()`-to-`c()` change while addressing #465. If that change is already present when implementation starts, do not duplicate or revert it; retain the useful regression test, NEWS entry, and snapshot verification from this plan.

## Review Focus

- Multiple workflow rows: exactly one heading must precede an otherwise unchanged table; pinned by Task 1's multi-row test.
- Markdown separation: the heading and following blank line must be the first two elements of `msg_post`; pinned by Task 1's exact assertion.
- Rendered reports: both Markdown and HTML snapshots must reflect the corrected structure, not merely the isolated R object; pinned by Task 2.
- Failing or unavailable CI: behavior must remain unchanged; covered by the existing tests in `tests/testthat/test-metadata.R:51-61` and `tests/testthat/test-check-ci.R:26-77`, run in Task 2.

## Root Cause

`R/check-ci.R:59-63` builds `msg_post` with:

```r
out$print$msg_post <- paste0 (
    "**GitHub Workflow Results**",
    "",
    knitr::kable (checks$info$github$workflows)
)
```

`paste0()` is vectorised over the character vector returned by `knitr::kable()`, so it prefixes every table row with the heading and never adds a standalone blank line. A local offline reproduction with two workflows produced four copies of the heading for the four-row Markdown table. Commit 911ab83 introduced this construction when moving CI output into `msg_post`.

The fix is to use `c()`: one heading element, one empty-string element, then the unchanged table elements.

---

### Task 1: Add Offline Regression Coverage and the Minimal Fix

**Files:**

- Modify: `tests/testthat/test-metadata.R` (add the test after `"CI check needs CI workflows"` at lines 51-61).
- Modify: `R/check-ci.R:59`.
- Modify: `NEWS.md:5-9`.

**Interfaces:**

- Consumes: Existing `output_pkgchk_ci(checks)`, returning a list with `check_pass`, `summary`, and `print`.
- Produces: For passing CI with workflows, `out$print$msg_post` is a character vector identical in structure to `c("**GitHub Workflow Results**", "", knitr::kable(workflows))`. No function signature changes.

- [ ] **Step 1: Write the failing regression test**

Add this test to `tests/testthat/test-metadata.R`:

```r
test_that ("GitHub workflow heading appears only once (#464)", {

    wf <- data.frame (
        name = c ("R-CMD-check", "test-coverage"),
        conclusion = c ("success", "success")
    )
    checks <- list (
        checks = list (has_url = TRUE),
        info = list (
            badges = "[![R-CMD-check](badge.svg)](actions)",
            github = list (workflows = wf)
        )
    )

    out <- output_pkgchk_ci (checks)
    msg_post <- out$print$msg_post

    expect_true (out$check_pass)
    expect_type (msg_post, "character")
    expect_identical (
        msg_post [1:2],
        c ("**GitHub Workflow Results**", "")
    )
    expect_identical (
        sum (grepl ("GitHub Workflow Results", msg_post, fixed = TRUE)),
        1L
    )
    expect_identical (
        msg_post [-(1:2)],
        as.character (knitr::kable (wf))
    )
})
```

- [ ] **Step 2: Run the test to verify it fails**

Run:

```bash
Rscript -e 'testthat::test_local(filter = "metadata")'
```

Expected: FAIL. The current implementation reports four heading occurrences instead of one, and its second element is a prefixed table separator rather than `""`.

- [ ] **Step 3: Implement the minimal fix**

In `R/check-ci.R:59`, change only the outer constructor from `paste0 (` to `c (`, leaving its three arguments and all surrounding code unchanged.

- [ ] **Step 4: Run the regression test to verify it passes**

Run:

```bash
Rscript -e 'testthat::test_local(filter = "metadata")'
```

Expected: PASS, including the new #464 test and the existing offline CI tests.

- [ ] **Step 5: Record the user-facing fix**

Under `## 0.3.4.001` → `### Minor changes` in `NEWS.md`, add:

```markdown
- The CI workflow table now has a single "GitHub Workflow Results" heading (#464).
```

- [ ] **Step 6: Commit after explicit user approval**

```bash
git add R/check-ci.R tests/testthat/test-metadata.R NEWS.md
git commit -m "fix: show workflow results heading once (#464)"
```

Include the executing agent's required `Co-Authored-By` trailer.

### Task 2: Refresh Report Snapshots and Verify the Suite

**Files:**

- Modify: `tests/testthat/_snaps/extra-checks/checks-extra.md:182-185`.
- Modify: `tests/testthat/_snaps/extra-checks/checks-extra.html:411-414`.
- Test: `tests/testthat/test-extra-checks.R:7-55`.

**Interfaces:**

- Consumes: Task 1's character-vector `msg_post`.
- Produces: Updated Markdown and HTML snapshots with one workflow heading and the same workflow data. No R interface changes.

- [ ] **Step 1: Run the snapshot-owning test with all checks enabled**

On Linux, where these file-snapshot assertions are enabled, with the required network access and credentials, run:

```bash
RRT_TEST_ALL=true Rscript -e 'testthat::test_local(filter = "extra-checks")'
```

Expected: snapshot failures limited to the corrected CI workflow section; testthat writes `.new` snapshot candidates.

- [ ] **Step 2: Review the snapshot candidates before accepting them**

Inspect the generated diff. In `checks-extra.md`, expect one `**GitHub Workflow Results**` line, then an empty line, then the existing table rows without heading prefixes. In `checks-extra.html`, expect the heading to appear once and the table markup to be regenerated from the corrected Markdown. Reject any change to workflow values, badges, section numbering, or unrelated checks.

- [ ] **Step 3: Accept only the reviewed snapshot changes**

Run:

```bash
Rscript -e 'testthat::snapshot_accept("extra-checks/")'
```

Expected: only `checks-extra.md` and `checks-extra.html` change. If Linux-only snapshot regeneration is unavailable locally, complete it in the project's Linux CI environment rather than hand-editing the HTML snapshot.

- [ ] **Step 4: Re-run the snapshot-owning test**

Run:

```bash
RRT_TEST_ALL=true Rscript -e 'testthat::test_local(filter = "extra-checks")'
```

Expected: PASS with no new snapshot candidates.

- [ ] **Step 5: Run the default package test suite**

Run:

```bash
Rscript -e 'testthat::test_local()'
```

Expected: PASS. This includes the offline #464 regression test; network-gated tests remain subject to their existing environment guards.

- [ ] **Step 6: Commit the reviewed snapshots after explicit user approval**

```bash
git add tests/testthat/_snaps/extra-checks/checks-extra.md tests/testthat/_snaps/extra-checks/checks-extra.html
git commit -m "test: update workflow heading snapshots (#464)"
```

Include the executing agent's required `Co-Authored-By` trailer.

## Out of Scope

- #465: making the overall `checks_to_markdown()` return value a character vector, including the `get_gp_text()`/`ci_checks_to_md()` change proposed in PR #461.
- The third point of #444: removing the CI section from `Other Checks`.
- Refactoring the generic print methods, changing workflow filtering, or redesigning the CI report.

## Open Questions

None for #464; the issue pins the expected output. The only coordination risk is the overlapping one-line fix in PR #461, handled by the global constraint above.
