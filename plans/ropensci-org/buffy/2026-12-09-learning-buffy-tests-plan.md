---
type: Plan
status: draft
---

# Learning Session: Buffy test suite (RSpec)

Date: 2026-12-09
Time Available: 30 minutes
Repo: /Users/maurolepore/git/ropensci-system/ropensci-org/buffy

## Learning Goals

**Primary Learning Goal:** By the end of this session, understand how testing works in buffy well enough to replace the AI-drafted spec with a minimal spec you wrote yourself, run it locally, and know it is safe to push.

**Supporting Objectives:**

- Run a single spec file and the full suite; know what green means here
- Explain which config block fires for each submission type and which Sidekiq jobs it queues
- Cut the staged spec down to the new behaviour: every pre-submission queues `editorcheck`
- Identify the pre-push check (focused spec, full suite, staged files)

Scope decision (2026-12-09): drop examples that preserve older behaviour (full Standard / full Stats submissions). Keep only the new pre-submission behaviour.

## Activities

### Activity 1: Run the staged spec (5 min)

**Goal:** See the runner work and learn what the staged spec currently asserts.
**Type:** explore
**Tasks:**

1. Check the branch and staged files: `git branch --show-current` and `git status --short`.
2. Run `bundle exec rspec spec/responders/ropensci/pre_submission_spec.rb`.
3. Read the output: how many examples ran, and what does each `it` description say?
**Checkpoints:**

- What command runs just this file?
- How many examples are in the staged spec?
**LLM role:** Interpret the output; explain the RSpec jargon; identify which examples test only the old behaviour.
**Timebox:** 5 minutes.

### Activity 2: Map config to queued jobs (8 min)

**Goal:** Understand what the last commit changed and what the spec needs to prove.
**Type:** map-drawing plus explore
**Tasks:**

1. Read `config/settings-production.yml` lines 25-95 (welcome responders).
2. Read `app/responders/welcome_responder.rb` lines 12-74 (`process_message`, `external_service`).
3. Draw the path: submission-type value -> matching welcome responder -> `external_service` array -> `ExternalServiceWorker.perform_async`.
**Checkpoints:**

- Which config block matches `Pre-submission`? Which matches `pre-envio`? Which matches `Standard`?
- For a pre-submission, which job names should be queued after the commit?
**LLM role:** Draw and update the ASCII map; answer what-does-this-code-do questions, not how-does-it-work questions.
**Timebox:** 8 minutes.

### Activity 3: Replace the staged spec with a minimal one (10 min)

**Goal:** Produce a small spec for the new behaviour, written by you, that passes.
**Type:** build-minimal
**Tasks:**

1. Unstage the AI-drafted spec (`git restore --staged spec/responders/ropensci/pre_submission_spec.rb`), then rewrite the file yourself.
2. Keep the helper seam (`production_config`, `welcome_responders`, `queued_service_names`, `dispatch`) but drop the preserves-services examples and any tests for old behaviour.
3. Write the smallest set of examples that proves every pre-submission queues `editorcheck` (e.g. English `Pre-submission`, Spanish `pre-envio`).
4. Run `bundle exec rspec spec/responders/ropensci/pre_submission_spec.rb` and make it green.
**Checkpoints:**

- What does each remaining example prove that the last commit changed?
- If an example fails, is the failure in the config, the helper, or the expectation?
**LLM role:** Ask one question at a time; help debug by asking what you expected vs what happened. Do not write the spec for you.
**Timebox:** 10 minutes.

### Activity 4: Pre-push check (5 min)

**Goal:** Know what to verify before pushing.
**Type:** explore
**Tasks:**

1. Run `bundle exec rspec spec` (the full suite).
2. Run `git status --short` and confirm only the intended spec file is staged.
**Checkpoints:**

- How many examples pass?
- Which files will the PR contain?
**LLM role:** Interpret results; flag anything unexpected.
**Timebox:** 5 minutes.

## Progress Tracking

- [x] Activity 1
- [x] Activity 2
- [x] Activity 3
- [x] Activity 4
