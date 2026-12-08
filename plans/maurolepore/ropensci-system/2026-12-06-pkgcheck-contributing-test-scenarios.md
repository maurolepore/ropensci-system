---
type: Plan
---

# pkgcheck CONTRIBUTING.md — test scenario reference

**Goal:** Give a new contributor, or an AI agent helping one, a single copy-pasteable reference for every way the `pkgcheck` test suite runs: fast local, full local, CI jobs, CRAN simulation, and Linux from a container, including the environment variables that switch between them.

**Status (2026-12-06):** Draft complete in this plan. The clone at `ropensci-review-tools/pkgcheck/` has an unmodified `CONTRIBUTING.md`; applying the draft there is a follow-up, not part of this plan.

**Scope:** Insert one `## Running tests` section after "Development guidelines" in `ropensci-review-tools/pkgcheck/CONTRIBUTING.md`. No test code, snapshots, or workflows change.

## Research basis

Source read with native tools in the clone (clones are out of OK scope): `DESCRIPTION`, `makefile`, `Dockerfile`, `data-raw/cran-test.R`, `cran-comments.md`, `NEWS.md`, `tests/testthat.R`, `tests/testthat/setup-network.R`, `tests/testthat/helper-check-data.R`, `tests/testthat/helper-snapshots-clean.R`, the `skip_on_cran()` / `skip_on_os()` call sites under `tests/testthat/`, and `.github/workflows/{R-CMD-check,test-coverage,pkgcheck,docker}.yaml`. Behaviour of `testthat::on_cran()`, `local_assume_not_on_cran()`, `test_local()`, and `test_check()` was confirmed from the installed testthat 3.3.2 source. Related KB context: [pkgcheck suite](../../../concepts/pkgcheck-suite.md).

## Findings

- Three independent layers control the suite: `NOT_CRAN` (`skip_on_cran()`), `RRT_TEST_ALL` / `GITHUB_JOB` (fast vs full, plus `PKGCHECK_NO_NETWORK`), and `skip_on_os()`.
- `testthat::test_local()` calls `local_assume_not_on_cran()`: with `NOT_CRAN` unset it sets `NOT_CRAN=true` for the run, so `make test` runs CRAN-skipped tests even under `Rscript`. `R CMD check` uses `test_check()` and does not do this, so non-interactive checks skip them. This distinction was initially documented incorrectly and is corrected in the draft.
- `GITHUB_JOB` is set by Actions, not contributors. `test-coverage` enables `test_all` everywhere it is checked; `pkgcheck` is only honoured in four files. `RRT_TEST_ALL=true` is the reliable local "all tests" switch.
- CI: `R-CMD-check.yaml` is fast/offline across macOS, Windows, and Ubuntu (including a development `pkgstats` variant); `test-coverage.yaml` is full; `pkgcheck.yaml` runs the action, not tests; `docker.yaml` builds the image using `RRT_TOKEN`.
- The Docker image hard-codes `NOT_CRAN=true`, `CI=true`, `ROPENSCI=true`; its `GITHUB_PAT` build secret is required by `cmdstanr`.
- Verification run 2026-12-06: `NOT_CRAN=false Rscript -e 'testthat::test_local()'` passes (minimal run). With `NOT_CRAN=true`, the full run reports 5 stale snapshot failures in `test-pkgcheck.R` — pre-existing output drift, not caused by documentation. Generated `*.new.*` snapshots were removed.
- Gotcha reproduced: when a whole test file is skipped (for example `test_all=false`), testthat prunes its tracked snapshot file — `tests/testthat/_snaps/check-ci.md` disappeared and was restored with `git restore`. The draft warns about this.

## Draft — paste verbatim into CONTRIBUTING.md

````markdown
## Running tests

`pkgcheck` uses testthat's 3rd edition (`Config/testthat/edition: 3` in
`DESCRIPTION`). Tests live in `tests/testthat/`, are loaded by
`tests/testthat.R`, and are controlled by three independent mechanisms: a
CRAN switch (`NOT_CRAN`), a fast/full switch (`RRT_TEST_ALL` or `GITHUB_JOB`),
and platform skips (`skip_on_os()`). Understanding those three is enough to
reproduce any scenario locally.

### The 30-second version

```sh
# Fast, offline suite: the normal local loop (identical to `make test`).
# Network is off; CRAN-skipped tests still run because test_local() assumes
# NOT_CRAN=true. Add NOT_CRAN=false for a truly minimal run.
Rscript -e 'testthat::test_local()'

# Full suite: network calls enabled, CRAN-skipped tests included
Rscript -e 'Sys.setenv (RRT_TEST_ALL = "true", NOT_CRAN = "true"); testthat::test_local()'

# Simulate CRAN: no tokens, and every GitHub API call is blocked
Rscript data-raw/cran-test.R

# Simulate `R CMD check`, and the stricter CRAN variant
Rscript -e 'rcmdcheck::rcmdcheck()'
Rscript -e 'rcmdcheck::rcmdcheck (args = list ("--as-cran", "--run-donttest"))'
```

On macOS and Linux the `makefile` provides `make test`, `make check`, and
`make checkcran` as shortcuts for the first, fourth, and fifth commands.
`make` is not assumed on Windows; use the `Rscript` forms there (or the same
lines in RStudio's console). Run these from the repository root.


### How the suite is gated

#### 1. `NOT_CRAN` controls `skip_on_cran()`

Twenty-one test files contain `testthat::skip_on_cran()` (usually at the top;
in `test-pkgcheck.R` it is inside the snapshot block). testthat's `on_cran()`
reads `NOT_CRAN`:

- `NOT_CRAN=true` → run them everywhere.
- `NOT_CRAN=false` → skip them everywhere, even interactively.
- Unset → it depends on how the tests are launched:
  - `testthat::test_local()` — and therefore `make test` — calls
    `local_assume_not_on_cran()`, which sets `NOT_CRAN=true` for the run. Those
    tests **run** even under `Rscript`.
  - `R CMD check` uses `testthat::test_check()`, which does not do this.
    Non-interactively (the normal case) those tests are **skipped**; in an
    interactive R session they would run.

So "fast" and "CRAN-like" are not the same thing here. Set `NOT_CRAN`
explicitly whenever the distinction matters. The production Docker image sets
`NOT_CRAN=true`, so tests inside that image include the CRAN-skipped files
unless you override it.

#### 2. `RRT_TEST_ALL` / `GITHUB_JOB` controls the slow and network tests

`tests/testthat/setup-network.R` sets `PKGCHECK_NO_NETWORK=true` unless the
suite is in "test all" mode. Several files also start with
`skip_if (!test_all)`. "Test all" is true when either:

- `RRT_TEST_ALL=true` — the local opt-in, or
- `GITHUB_JOB` is `test-coverage` or `pkgcheck` — set automatically by GitHub
  Actions, not by a contributor.

`GITHUB_JOB` is not honoured uniformly: `test-pkgcheck.R`,
`test-goodpractice.R`, `test-check-scrap.R`, and `setup-network.R` also accept
`pkgcheck`, while `test-extra-checks.R`, `test-check-ci.R`, and
`test-check-left-assign.R` accept only `test-coverage`. Set `RRT_TEST_ALL=true`
to enable everything.

With `PKGCHECK_NO_NETWORK=true`, `has_gh_access()` in `R/utils.R` returns
`FALSE`, so checks that would query GitHub degrade gracefully instead of
calling out. The suite is designed to pass offline; mock responses for a few
GitHub and URL calls are stored under `tests/testthat/gh*/` and
`tests/testthat/url_*/` via `httptest2::with_mock_dir()`.

#### 3. `skip_on_os()` controls platform-specific tests

Paths, shells, and external tools differ across systems, so some files skip
on Windows, some on macOS, and snapshot comparisons are only meaningful on
Linux. See [Platform differences](#platform-differences) below.


### Scenarios

| Scenario | Command | Effect |
| --- | --- | --- |
| Fast local / offline | `Rscript -e 'testthat::test_local()'` (or `make test`) | Network off; `test_all` files skipped. `skip_on_cran()` files still run (see above). No token needed. |
| Minimal / CRAN-like skip set | `NOT_CRAN=false Rscript -e 'testthat::test_local()'` | Same as above, plus the 21 `skip_on_cran()` files are skipped. |
| One file while developing | `Rscript -e 'testthat::test_local (filter = "urls")'` | Runs only `test-check-urls.R`. Use `testthat::test_file ("tests/testthat/test-check-urls.R")` in an interactive session. |
| All tests locally | `Rscript -e 'Sys.setenv (RRT_TEST_ALL = "true", NOT_CRAN = "true"); testthat::test_local()'` | Network on, CRAN-skipped and `test_all` files included. Needs a GitHub token for the live calls (see below). |
| Simulate CRAN tests | `Rscript data-raw/cran-test.R` | Unsets tokens, neutralises the local git credential helper, blocks all `api.github.com` calls, then runs the suite. |
| `R CMD check` | `make check` / `Rscript -e 'rcmdcheck::rcmdcheck()'` | Builds and checks the package; mirrors the `R-CMD-check.yaml` job. |
| Strict CRAN check | `make checkcran` | Adds `--as-cran --run-donttest`. |
| Coverage job | `Rscript -e 'Sys.setenv (GITHUB_JOB = "test-coverage"); covr::package_coverage (quiet = FALSE, clean = FALSE, install_path = file.path (tempdir (), "package"))'` | Same test selection as `test-coverage.yaml`. |
| pkgcheck job | `Rscript -e 'Sys.setenv (GITHUB_JOB = "pkgcheck"); testthat::test_local()'` | Enables `test_all` in the files that recognise that job name. |
| Official Docker image | `docker build --secret id=GITHUB_PAT,env=GITHUB_PAT -t pkgcheck .` then `docker run --rm -it pkgcheck bash` | Reproduces the full runtime environment (see [Linux in a container](#linux-in-a-container)). |

For live network calls locally, authenticate with GitHub in either of these
ways — `gh auth login()`, or `Sys.setenv (GITHUB_TOKEN = "<token>")`. `gh` and
`gh::gh_token()` pick up `GITHUB_TOKEN`, `GITHUB_PAT`, or a git credential
helper. Without one, network-dependent tests still run but exercise the
graceful-failure paths.

`data-raw/cran-test.R` is a network *audit*, not a clean test run: its own
comments note that some tests may fail and snapshots may change. Read the
summary it prints — the pass condition is "GitHub API calls: none detected".


### What CI actually runs

| Workflow | Trigger | Job name / `GITHUB_JOB` | Test mode |
| --- | --- | --- | --- |
| `.github/workflows/R-CMD-check.yaml` | push/PR to main | `R-CMD-check` | Fast/offline: `test_all` is false and `NOT_CRAN` is unset, so `skip_on_cran()` tests skip. Matrix: macOS + Windows (R release), Ubuntu (R devel, release, and release with a development `pkgstats`). |
| `.github/workflows/test-coverage.yaml` | push/PR to main | `test-coverage` | Full: `covr::package_coverage()`, with `GITHUB_PAT` from secrets and `CODECOV_TOKEN` for upload. Ubuntu only. |
| `.github/workflows/pkgcheck.yaml` | push to main, manual | `pkgcheck` | Runs `pkgcheck-action` on the package itself; does not run the test suite. |
| `.github/workflows/docker.yaml` | push to main, weekly, manual | `build` | Builds and pushes the image; requires `RRT_TOKEN` to dispatch the `pkgcheck-action` rebuild. |

The Linux jobs install extra system packages (`autoconf automake git global
libgit2-dev libglpk-dev`) and build universal-ctags from source; the left-
assignment check uses ctags. `R-CMD-check.yaml` passes
`build_args: c("--no-manual", "--compact-vignettes=gs+qpdf")`.

When diagnosing a CI-only failure, set the same `GITHUB_JOB` value locally and
use the commands in the scenario table. Note that GitHub sets many other
variables automatically (`GITHUB_ACTIONS=true`, `GITHUB_REPOSITORY`); `is_test_env()`
in `R/utils.R` treats `GITHUB_ACTIONS=true` together with
`PKGCHECK_CACHE_DIR` pointing at `tempdir()/pkgcheck` as a test environment,
which stabilises report output.


### Environment variable reference

| Variable | Values | Set by | Effect |
| --- | --- | --- | --- |
| `RRT_TEST_ALL` | `true` | Contributor | Enables the full suite locally: no `PKGCHECK_NO_NETWORK`, no `skip_if(!test_all)`. |
| `GITHUB_JOB` | `test-coverage`, `pkgcheck`, `R-CMD-check` | GitHub Actions | Same as above in the files that recognise the value. |
| `NOT_CRAN` | `true` / `false` / unset | Contributor; `true` in the Docker image | Enables or skips `skip_on_cran()` tests. When unset, `test_local()` assumes `true` while a non-interactive `R CMD check` treats it as CRAN. |
| `PKGCHECK_NO_NETWORK` | `true` | `tests/testthat/setup-network.R` | Forces offline behaviour via `has_gh_access()`. |
| `PKGCHECK_TESTS` | `true` | Test helpers | Makes `is_test_env()` true, so report output is stable across machines. |
| `PKGCHECK_CACHE_DIR` | A directory path | `.onLoad()` (user cache), test helpers (`tempdir()/pkgcheck`) | Where cached check results live. Isolating it per test run avoids stale results. |
| `PKGCHECK_SRR_REPORT_FILE`, `PKGCHECK_TEST_NETWORK_FILE` | Fixed filenames such as `report.html`, `network.html` | Test helpers | Stable names for snapshot tests. |
| `GP_EXCLUDE_CHECK_GROUPS` | `covr,cyclocomp,lintr,rcmdcheck` | Test helpers | Skips slow or OS-dependent `goodpractice` groups in test fixtures. |
| `GITHUB_TOKEN`, `GITHUB_PAT` | Token value | CI secrets; `gh auth login()` locally | Allows live GitHub queries. Never commit these. |
| `GITHUB_ACTIONS` | `true` | GitHub Actions | Affects `is_test_env()` and report wording. |
| `CI`, `ROPENSCI`, `ARROW_S3`, `TORCH_INSTALL`, `CMDSTAN_PATH` | See `Dockerfile` | Docker image | Full runtime environment for the published image, not test switches. |

`ROPENSCI_REVIEW_BOT=true` changes the print method and is mocked in
`test-metadata.R`; `PKGCHECK_BG` and `PKGCHECK_PXBG_STOP` are internal to
`pkgcheck_bg()`. Secrets and their renewal are documented under
[Notes for maintainers](#notes-for-maintainers-tokens-and-secrets).


### Platform differences

| Platform | What is skipped | Consequence |
| --- | --- | --- |
| Linux | Nothing beyond the CRAN/fast switches | The most complete run; snapshot files are compared here. |
| macOS | `test-path-fns.R`, `test-github.R`, `test-check-unique-fn-names.R`, part of `test-check-ci.R`; snapshot comparisons | Path and GitHub-API fixture differences. |
| Windows | `test-cache.R`, `test-path-fns.R`, `test-check-default-branch.R`, `test-check-srr.R`, `test-check-goodpractice.R`, `test-check-covr.R`, `test-pkgcheck_bg.R`, `test-extra-env-check.R`, parts of `test-github.R`, `test-check-unique-fn-names.R`, and the `test-pkgcheck.R` snapshots | Many filesystem/tooling assumptions; rely on the Windows CI job for these. |

Snapshot helpers in `tests/testthat/helper-snapshots-clean.R` redact
machine-specific paths, timestamps, package versions, and `rcmdcheck` output.
If a snapshot fails after an intentional output change, review the diff before
accepting it with `testthat::snapshot_accept()`; some snapshot assertions are
explicitly Linux-only (`test-extra-checks.R`). The reverse is also worth
knowing: testthat prunes the snapshot file of a test file that is skipped in
its entirety — `tests/testthat/_snaps/check-ci.md` disappears when `test_all`
is false. Check `git status` after a reduced run and restore pruned files with
`git restore <path>` before committing.


### Linux in a container

You do not need a Linux machine to verify Linux behaviour. The Dockerfile at
the repository root reproduces the production image, but it is heavy (it
installs cmdstan, torch, Quarto, Nix, and Julia) and needs a `GITHUB_PAT`
build secret for `cmdstanr`:

```sh
docker build --secret id=GITHUB_PAT,env=GITHUB_PAT -t pkgcheck .
docker run --rm -it pkgcheck bash
```

Because that image sets `NOT_CRAN=true`, the CRAN-skipped tests are enabled by
default; set `RRT_TEST_ALL=true` as well if you want live network calls. For
the fast suite use `NOT_CRAN=false Rscript -e 'testthat::test_local()'`.

For a quicker contributor container, start from the same r2u base and install
only what the tests need:

```sh
docker run --rm -it -v "$PWD":/work -w /work eddelbuettel/r2u:24.04 bash
```

Then, inside the container:

```sh
apt-get update
apt-get install -y --no-install-recommends \
  autoconf automake git global libgit2-dev libglpk-dev \
  libxml2-dev libcurl4-openssl-dev libssl-dev
git clone --depth 1 https://github.com/universal-ctags/ctags.git /tmp/ctags
cd /tmp/ctags && ./autogen.sh && ./configure --prefix=/usr && make -j2 && make install
cd /work
Rscript -e 'install.packages ("remotes"); remotes::install_deps (dependencies = TRUE)'
Rscript -e 'testthat::test_local()'
```

Add `-e GITHUB_TOKEN=...` to the `docker run` line if you need the full suite.


### A simple workflow for macOS and Windows contributors

1. Install current R and, optionally, RStudio. Install dependencies once with
   `Rscript -e 'remotes::install_deps (dependencies = TRUE)'`.
2. While editing, run the fast offline suite from RStudio or a terminal:
   `Rscript -e 'testthat::test_local()'`, or add `NOT_CRAN=false` for a
   smaller run. Iterate on one file with `filter` / `testthat::test_file()`.
3. Before opening a PR, run the full suite with
   `Rscript -e 'Sys.setenv (RRT_TEST_ALL = "true", NOT_CRAN = "true"); testthat::test_local()'`
   after `gh auth login()`. Ignore network flakiness only when you can explain
   it; the suite is meant to degrade gracefully.
4. Let CI cover the matrix you cannot reproduce locally (Windows, macOS,
   R-devel, and the strict CRAN check). If you need a Linux sanity check before
   pushing, use the lightweight container above.
5. Set `NOT_CRAN` explicitly in steps 2 and 3 so an interactive session and a
   terminal run select the same tests.

An AI agent helping a contributor should start from the "30-second version",
choose the row of the scenario table that matches the request, and only set
`RRT_TEST_ALL` when live network access is intended or explicitly requested.
````

## Follow-ups

- [ ] Apply the draft after the "Development guidelines" section of `ropensci-review-tools/pkgcheck/CONTRIBUTING.md` (the rest of that file stays as-is).
- [ ] Re-run the minimal command (expected pass) and the full command (expect the 5 known stale snapshot diffs in `test-pkgcheck.R`).
- [ ] If the stale snapshots should be refreshed, do that in a separate ticket/PR; this plan only covers documentation.
- [ ] Commit this KB working tree with `Co-Authored-By: Hy4 flash Free (OpenCode) <noreply@opencode.ai>`; stage only this plan file — `tools/aliases.zsh` is unrelated local work.

## 2026-12-08 addendum - `test_all` alias

Commit `5b353c9` ("Lots of new commands") added `alias test_all='RRT_TEST_ALL=true'` to `tools/aliases.zsh`, now indexed in [Personal ops tooling](../../../concepts/personal-ops-tooling.md). The alias only assigns a shell variable; it does not export it (verified with an interactive zsh), so R subprocesses cannot see it through `Sys.getenv()`. The `Rscript -e 'Sys.setenv (RRT_TEST_ALL = "true", NOT_CRAN = "true"); testthat::test_local()'` recipe above remains the reliable way to run the full suite locally.
