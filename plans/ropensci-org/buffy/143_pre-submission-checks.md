---
type: Plan
status: draft
---

# Pre-submission Package and SRR Checks Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make every new pre-submission enqueue the existing `check package` service, and make stats pre-submissions additionally enqueue the existing `check srr` service.

**Architecture:** Reuse Buffy's existing `WelcomeResponder` external-service support; no Ruby implementation changes are needed. Convert the general pre-submission responder's single `pkgmatch` service to the already-supported array form and append `editorcheck`, then add the existing `srrcheck` service to the stats-only pre-submission responder.

**Tech Stack:** YAML, Ruby, RSpec, Sidekiq. No new dependencies.

**Spec:** [ropensci-org/buffy#143](https://github.com/ropensci-org/buffy/issues/143). The user explicitly scoped this to the missing pre-submission behavior: preserve every existing submission action.

## Global Constraints

- Modify only the `pre_submission` and `pre_submission_stats` blocks in `config/settings-production.yml`, plus the new regression spec.
- Do not change the `standard` or `submission_stats` welcome responders, the manual `external_service` commands, any Ruby implementation, or dependencies.
- Preserve the existing pre-submission messages, `0/presubmission` and `stats` labels, `pkgmatch` call, submission-type patterns (`Pre-submission|pre-envio`), and stats-category body regex.
- Reuse the existing service definitions: `editorcheck` from `config/settings-production.yml:194-212` and `srrcheck` from `config/settings-production.yml:227-243`. Do not copy their manual-command authorization settings into the welcome responders.
- Work from the `ropensci` branch, which contains production configuration.
- No git mutations without explicit user approval. The commit step below is conditional on that approval; an agent-made commit must include its `Co-Authored-By` trailer.

## Review Focus

1. A non-stats pre-submission must enqueue `pkgmatch` and `editorcheck` exactly once each, but never `srrcheck` (Task 1, Steps 1 and 4).
2. A stats pre-submission must enqueue `pkgmatch`, `editorcheck`, and `srrcheck` exactly once each while retaining both existing labels (Task 1, Steps 1 and 4).
3. A Spanish `pre-envio` must receive the same package check as an English pre-submission (Task 1, Step 1).
4. Full `Standard` and `Stats` submissions must retain their current services; in particular, this change must not add automatic `srrcheck` to full Stats submissions (Task 1, Step 1).
5. A package repository URL that includes a non-default branch must reach both check workers unchanged, with the existing template/silent response behavior (Task 1, Step 1).

---

### Task 1: Configure and prove pre-submission checks

**Files:**

- Modify: `config/settings-production.yml:55-79`
- Create: `spec/responders/ropensci/pre_submission_spec.rb`

**Interfaces:**

- Consumes: `WelcomeResponder#external_service` singular and array forms (`app/responders/welcome_responder.rb:48-65`), conditional dispatch through `Responder#call`, and `ExternalServiceWorker.perform_async(service, locals)`.
- Produces: one Sidekiq job per configured service. Each job's first argument is the serialized service hash (including `"name"`); its second argument contains `"repourl"`, `"repo"`, and `"issue_id"`.

- [ ] **Step 1: Write the failing production-configuration regression spec**

Create `spec/responders/ropensci/pre_submission_spec.rb` with `require_relative "../../spec_helper.rb"` and a description such as `"rOpenSci pre-submission welcome responders"`.

Use this exact test seam:

```ruby
def production_config
  path = File.expand_path("../../../config/settings-production.yml", __dir__)
  yaml = YAML.load(ERB.new(File.read(path)).result)
  Sinatra::IndifferentHash[yaml.fetch("buffy")]
end

def welcome_responders
  @welcome_responders ||= ResponderRegistry.new(production_config)
    .responders.grep(WelcomeResponder)
end

def queued_service_names
  ExternalServiceWorker.jobs.map { |job| job.fetch("args").first.fetch("name") }
end
```

Add a `dispatch(submission_type, stats: false)` helper that:

- Builds an issue body with `<!--submission-type-->...<!--end-submission-type-->`, `<!--repourl-->https://github.com/U-Shift/GTFShift/tree/ropensci-software-review<!--end-repourl-->`, and either `- [x] Spatial Analyses` or `- [ ] Spatial Analyses`.
- Builds an `OpenStruct` context with `event_action: "issues.opened"`, `issue_id: 143`, `issue_author`, `issue_title`, `issue_labels: []`, `repo: "ropensci/software-review"`, and `sender`.
- Calls `disable_github_calls_for` on every welcome responder, then invokes each through `responder.call("", context)` so the production conditions are exercised.

Add these examples and assertions:

```ruby
it "checks the package but not srr for a standard pre-submission" do
  dispatch("Pre-submission")
  expect(queued_service_names).to contain_exactly("pkgmatch", "editorcheck")
end

it "checks the package and srr for a stats pre-submission" do
  dispatch("Pre-submission", stats: true)
  expect(queued_service_names).to contain_exactly("pkgmatch", "editorcheck", "srrcheck")
end

it "checks the package for a Spanish pre-submission" do
  dispatch("pre-envio")
  expect(queued_service_names).to contain_exactly("pkgmatch", "editorcheck")
end

it "preserves services for a full Standard submission" do
  dispatch("Standard")
  expect(queued_service_names).to contain_exactly("pkgmatch", "editorcheck")
end

it "preserves services for a full Stats submission" do
  dispatch("Stats", stats: true)
  expect(queued_service_names).to contain_exactly("pkgmatch", "editorcheck")
end
```

In the stats pre-submission example, also assert that the responder named `pre_submission` received `label_issue(["0/presubmission"])` and the responder named `pre_submission_stats` received `label_issue(["stats"])`. Find responders by `params[:name]`; `disable_github_calls_for` already stubs `label_issue`.

Add a final service-configuration example after `dispatch("Pre-submission", stats: true)`:

- Inspect `ExternalServiceWorker.jobs` and assert `editorcheck` includes `"url" => "https://reviewbot.ropensci.org/editorcheck"`, `"method" => "get"`, `"data_from_issue" => ["repo", "repourl", "issue_id"]`, and `"template_file" => "goodpractice.md"`.
- Assert `srrcheck` includes `"url" => "https://reviewbot.ropensci.org/srrcheck"`, `"method" => "get"`, the same `data_from_issue`, and `"silent" => true`.
- For both jobs, assert the second argument's `"repourl"` equals `"https://github.com/U-Shift/GTFShift/tree/ropensci-software-review"`.
- Assert both service `query_params` hashes have a `"secret"` key; do not assert or record a secret value.

- [ ] **Step 2: Run the new spec to verify the new behavior fails**

Run: `bundle exec rspec spec/responders/ropensci/pre_submission_spec.rb`

Expected: the three pre-submission examples and service-configuration example FAIL because only `pkgmatch` is currently enqueued; the two full-submission characterization examples PASS.

- [ ] **Step 3: Add the existing services to the two pre-submission responders**

In `config/settings-production.yml`, change only `pre_submission.external_service` to this array, retaining its current `pkgmatch` values and adding `editorcheck`:

```yaml
          external_service:
            - pkgmatch:
                url: https://reviewbot.ropensci.org/pkgmatch
                method: get
                query_params:
                  secret: <%= ENV['PKGCHECK_TOKEN'] %>
                data_from_issue:
                  - repourl
                  - repo
                  - issue_id
                silent: true
            - editorcheck:
                url: https://reviewbot.ropensci.org/editorcheck
                method: get
                query_params:
                  secret: <%= ENV['PKGCHECK_TOKEN'] %>
                data_from_issue:
                  - repo
                  - repourl
                  - issue_id
                template_file: goodpractice.md
```

Leave every other `pre_submission` key unchanged. In `pre_submission_stats`, retain the existing conditions and `add_labels`, and add:

```yaml
          external_service:
            name: srrcheck
            url: https://reviewbot.ropensci.org/srrcheck
            method: get
            query_params:
              secret: <%= ENV['PKGCHECK_TOKEN'] %>
            data_from_issue:
              - repo
              - repourl
              - issue_id
            silent: true
```

Do not alter `standard`, `submission_stats`, or the manual `external_service` entries.

- [ ] **Step 4: Run the focused specs to verify they pass**

Run: `bundle exec rspec spec/responders/ropensci/pre_submission_spec.rb spec/responders/welcome_responder_spec.rb`

Expected: PASS for all examples, including the existing generic singular/array external-service specs.

- [ ] **Step 5: Run the full suite**

Run: `bundle exec rspec spec`

Expected: PASS with no failures. The new spec parses the production YAML through ERB on every run, so this also validates the edited production configuration.

- [ ] **Step 6: Commit only after explicit user approval**

```bash
git add config/settings-production.yml spec/responders/ropensci/pre_submission_spec.rb
git commit -m "run package and srr checks on pre-submissions (#143)"
```

Include the executing agent's required `Co-Authored-By` trailer in the commit message.

---

## Scope change (2026-12-09)

The user subsequently asked for full **Stats** submissions to trigger `check srr` too, making Stats pre-submissions and full submissions symmetrical. This supersedes the original constraint that full submissions remain unchanged and Review Focus item 4's expectation that full Stats gain no `srrcheck`.

Implementation: add the existing `srrcheck` service to `submission_stats` in `config/settings-production.yml`. The full-Stats spec now expects `pkgmatch`, `editorcheck`, and `srrcheck`. Full Standard submissions remain unchanged.

---

## Revert of scope change (2026-12-09)

The full-Stats `srrcheck` addition above was reverted at the user's direction because `check package` results already include srr checks for full submissions.

Effective behavior: full submissions remain unchanged; only Stats pre-submissions gain the automatic `srrcheck` job.

---

## Work location (2026-12-09)

The implementation is committed on local branch `143-pre-submission-checks` in the main Buffy clone `/Users/maurolepore/git/ropensci-system/ropensci-org/buffy`, forked from `ropensci` at `dc0d294`. The commit is `d12e0b4`; it has not been pushed.

- Production config: `config/settings-production.yml` — included in `d12e0b4`.
- Regression spec: `spec/responders/ropensci/pre_submission_spec.rb` — included in `d12e0b4`, including the Spanish-stats example and worker-locals assertions.
- The earlier linked worktree and its `.superpowers/sdd/143_pre-submission-checks` review artifacts were removed after the commit; the commit is now the record of the work.

The plan itself is in the KB and is committed separately. Latest verification in the main clone: `bundle exec rspec spec` — 925 examples, 0 failures.

---

## Addendum (2026-12-13): match pre-submissions by label

[PR ropensci-org/buffy#162](https://github.com/ropensci-org/buffy/pull/162) (closes [#160](https://github.com/ropensci-org/buffy/issues/160)) continues this feature on local branch `160_Pre-submissions-check-package`. During review Maelle flagged that Portuguese pre-submissions were missed: the `submission-type` values are `Pre-submission` (en), `pre-envio` (es), and `Pré-submissão` (pt), while the config matched only the first two.

Both `pre_submission` and `pre_submission_stats` now trigger on `if: labels: ["0/presubmission"]` instead of `value_matches` on `submission-type`. All three pre-submission templates in `ropensci/software-review` declare that label in their frontmatter (added in [PR #797](https://github.com/ropensci/software-review/pull/797)), so it exists when the `issues.opened` responder runs and cannot be removed by editing the issue body. Buffy supports the condition at `app/lib/responder.rb:129` and `docs/configuration.md:180`.

This supersedes the Global Constraints that said to preserve the `submission-type` patterns and the `add_labels: 0/presubmission` entry: that `add_labels` was removed as a no-op, while `pre_submission_stats` still adds `stats`. The existing regression spec's `OpenStruct` context now needs `issue_labels: [{"name" => "0/presubmission"}]` (the `issue_labels: []` above no longer exercises the condition). Per the user's direction, no additional tests were added.

Commit `1e87c58` on `160_Pre-submissions-check-package` (not pushed). Verification: `bundle exec rspec` — 946 examples, 0 failures.

---

## Addendum (2026-12-18): issue #161 — stats pre-submissions trigger srrcheck

[Issue ropensci-org/buffy#161](https://github.com/ropensci-org/buffy/issues/161) tracks the srrcheck half of this plan. The production config already triggers `srrcheck` for stats pre-submissions (commit `cb7aaa1`), so no config change was needed. The #162 squash merge (`095e579`) switched pre-submission matching to the `0/presubmission` label but left `spec/responders/ropensci/pre_submission_spec.rb` dispatching with `issue_labels: []`, so its srrcheck regression examples failed.

Implementation on branch `161_stats-pre-submissions-trigger-srr` (commit `5955f38`, not pushed): the spec dispatch now supplies the `0/presubmission` label by default, full-submission characterization examples pass `labels: []`, the stale `label_issue(["0/presubmission"])` assertion was removed (that `add_labels` was dropped as a no-op in #162), and `submissions_trigger_external_services_spec.rb` gained a focused stats pre-submission example asserting `pkgmatch`, `editorcheck`, and `srrcheck`.

Verification: `bundle exec rspec spec` — 955 examples, 0 failures.

---

## Addendum (2026-12-18): remove duplicate example after review

Review found the new stats pre-submission example in `spec/responders/ropensci/submissions_trigger_external_services_spec.rb` duplicated existing coverage in `spec/responders/ropensci/pre_submission_spec.rb`. The commit was amended to revert that file to its previous state; only `pre_submission_spec.rb` now changes. Final commit on branch `161_stats-pre-submissions-trigger-srr`: `47e4706`, not pushed.

Verification: `bundle exec rspec spec` — 954 examples, 0 failures.

---

## Addendum (2026-12-18): correct base and restore config change in #161

The previous addendum was based on a stale local `ropensci` branch that had been rebased onto the closed PR #158 (#143). Upstream `origin/ropensci` does **not** contain `srrcheck` for `pre_submission_stats` nor `spec/responders/ropensci/pre_submission_spec.rb`; that is why PR #166 initially showed 18 files and conflicted.

After resetting the branch onto `origin/ropensci` and cherry-picking the fix, the PR now contains 2 files: the missing `srrcheck` config block in `config/settings-production.yml` and the new regression spec `spec/responders/ropensci/pre_submission_spec.rb`. Commit `dbd7bd6` on `161_stats-pre-submissions-trigger-srr` was force-pushed to update PR #166.

Verification: `bundle exec rspec spec` — 954 examples, 0 failures.
