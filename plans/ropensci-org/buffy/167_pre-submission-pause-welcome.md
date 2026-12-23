---
type: Plan
status: draft
---

# Pre-submission Holiday Pause Welcome Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make new pre-submissions welcome authors with the same holiday-pause message full submissions already post.

**Architecture:** Mirror the pause toggle in `config/settings-production.yml`: comment out the normal pre-submission welcome and enable the existing pause text in the `pre_submission` responder, leaving its label condition and external services untouched. Add one regression example to the production-config spec so a future pause/unpause can't update only `standard` and miss `pre_submission` again.

**Tech Stack:** YAML (parsed through ERB), RSpec, Ruby. No app code or dependency changes.

**Spec:** [ropensci-org/buffy#167](https://github.com/ropensci-org/buffy/issues/167). Evidence: [ropensci/software-review#848 comment](https://github.com/ropensci/software-review/issues/848#issuecomment-7931254892) posted the old pre-submission welcome on 2026-12-22, while commit `7409be0` had switched only the `standard` welcome to the pause message.

## Global Constraints

- Work from the `ropensci` branch, which carries production configuration. Current base commit: `7409be0`.
- Modify only `config/settings-production.yml` and `spec/responders/ropensci/submissions_trigger_external_services_spec.rb`. No Ruby implementation, docs, or dependency changes.
- Do not change the `standard`, `submission_stats`, or `pre_submission_stats` responders, nor the `pre_submission` condition (`if: labels: ["0/presubmission"]`) or its `external_service` entries (`pkgmatch`, `editorcheck`).
- Use this exact pause text (copied verbatim from the `standard` message at `config/settings-production.yml:34`): `⭐️ Thanks for submitting to rOpenSci.  We are taking a break for the holidays. Activities are currently paused until January 4th 2027. Please alert us here on or after that date to proceed with your submission. ⭐️` (two spaces after the first period are intentional).
- Comment out the normal pre-submission message rather than deleting it: `# message: "Thanks for your pre-submission to rOpenSci, our editors will reply soon."`
- Do not unpause or touch PR #155; restoring normal messages is separate work.
- No git mutations without explicit user approval. The commit step below is conditional on that approval; an agent-made commit must include its `Co-Authored-By` trailer.

## Review Focus

1. A pre-submission must post the pause message instead of the old pre-submission welcome (Task 1, Steps 1 and 3).
2. The pre-submission responder must post exactly one message, not one per matching responder (Task 1, Step 1 `.once` assertion).
3. Pre-submission package and editor checks must keep working while the public message changes (Task 1, Step 4 existing example in the same spec).
4. Standard, Spanish-translated, and Stats full submissions must keep their current pause message and services (Task 1, Step 4 full suite; no `standard` config edits in Step 2).
5. A stats pre-submission must still receive the welcome: `pre_submission_stats` only adds labels, and `pre_submission` matches the `0/presubmission` label, so the pause message applies unchanged (Task 1, Step 3 leaves the label condition untouched).

---

### Task 1: Configure the pre-submission pause message and pin it with a spec

**Files:**

- Modify: `config/settings-production.yml:56-60`
- Modify: `spec/responders/ropensci/submissions_trigger_external_services_spec.rb`

**Interfaces:**

- Consumes: `WelcomeResponder#process_message` posting `params[:message]` through `respond` → `bg_respond` (`app/responders/welcome_responder.rb:12`, `app/lib/actions.rb:4-6`), `ResponderRegistry` naming list entries via `params[:name]` (`app/lib/responder_registry.rb:55-68`), and `disable_github_calls_for` stubbing `bg_respond` with RSpec `allow` so `have_received` works (`spec/support/common_actions.rb:22-42`).
- Produces: nothing new for later tasks; the single task is self-contained.

- [ ] **Step 1: Add the failing regression example**

Append this example inside `describe "Submissions trigger external services" do` in `spec/responders/ropensci/submissions_trigger_external_services_spec.rb`:

```ruby
  it "welcomes a pre-submission with the pause message" do
    dispatch("Pre-submission")
    pre_submission = welcome_responders.find { |responder| responder.params[:name] == "pre_submission" }
    expect(pre_submission).to have_received(:bg_respond)
      .with(a_string_including("Activities are currently paused until January 4th 2027")).once
  end
```

- [ ] **Step 2: Run the focused spec to verify it fails**

Run: `bundle exec rspec spec/responders/ropensci/submissions_trigger_external_services_spec.rb`

Expected: the new example FAILS with `expected ... to have received :bg_respond with ... "Activities are currently paused until January 4th 2027"`, because `pre_submission` currently posts `"Thanks for your pre-submission to rOpenSci, our editors will reply soon."`; the existing two examples PASS.

- [ ] **Step 3: Enable the pause message in the pre_submission responder**

In `config/settings-production.yml`, replace only line 60 (`pre_submission.message`) with:

```yaml
          # message: "Thanks for your pre-submission to rOpenSci, our editors will reply soon."
          message: "⭐️ Thanks for submitting to rOpenSci.  We are taking a break for the holidays. Activities are currently paused until January 4th 2027. Please alert us here on or after that date to proceed with your submission. ⭐️"
```

Leave `if` and `external_service` under `pre_submission` unchanged. Leave the `standard` responder unchanged (it already has the same pause message active).

- [ ] **Step 4: Verify the focused specs pass**

Run: `bundle exec rspec spec/responders/ropensci/submissions_trigger_external_services_spec.rb`

Expected: PASS for all three examples, including the existing `queues pkgmatch and editorcheck for a pre-submission` and `queues pkgmatch and editorcheck for a Portuguese standard submission` examples.

- [ ] **Step 5: Run the full suite**

Run: `bundle exec rspec spec`

Expected: PASS, 0 failures. This re-parses `config/settings-production.yml` through ERB in the production-config spec and exercises the rest of the responder suite.

- [ ] **Step 6: Commit only after explicit user approval**

```bash
git add config/settings-production.yml spec/responders/ropensci/submissions_trigger_external_services_spec.rb
git commit -m "Welcome pre-submissions with the pause message (#167)"
```

Include the executing agent's required `Co-Authored-By` trailer in the commit message.
