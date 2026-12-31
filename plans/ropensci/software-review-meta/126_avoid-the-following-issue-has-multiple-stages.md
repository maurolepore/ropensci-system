---
type: Plan
status: draft
description: "assign editor re-adds 1/editor-checks to submissions at a later stage; fix it test-first in buffy (ropensci-org/buffy#97) with an opt-in guard on add_labels."
---
# Avoid "The following issue has multiple stages"

[ropensci/software-review-meta#126](https://github.com/ropensci/software-review-meta/issues/126), assigned to maurolepore. maelle asked "wrong repo?": the bug is in buffy, and [ropensci-org/buffy#97](https://github.com/ropensci-org/buffy/issues/97) (maelle, 2023, open) already reports it. So the work happens on buffy#97, and #126 closes as a duplicate.

## What happens

On [software-review#805](https://github.com/ropensci/software-review/issues/805):

| Time (UTC) | Event |
| --- | --- |
| 2026-11-21 13:10 | `seeking reviewers`: `2/seeking-reviewer(s)` added, `1/editor-checks` removed |
| 2026-11-22 13:06 | `assign @HaoZeke as editor` |
| 2026-11-22 13:07 | `1/editor-checks` added again |
| 2026-11-24 13:32 | `1/editor-checks` removed by hand |

In `config/settings-production.yml` (`ropensci` branch), `assign_editor` always adds `1/editor-checks`. Buffy's `process_adding_labels` (`app/lib/responder.rb`) adds configured labels without looking at the issue's labels. The dashboard (`R/reviews.R`) then flags any issue with more than one `N/` stage label.

Buffy's `if: labels:` condition can't fix this. When it fails, it rejects the whole command, but the editor must still be assigned. Only the labeling should be skipped.

## Fix

Add an opt-in labeling setting, `add_labels_unless_labeled`: if the issue has any of these labels, the responder skips `add_labels`. `remove_labels` runs as before. In the ropensci config, `assign_editor` lists the stages after editor checks:

```yaml
assign_editor:
  add_labels:
    - 1/editor-checks
  add_labels_unless_labeled:
    - 2/seeking-reviewer(s)
    - 3/reviewer(s)-assigned
    - 4/review(s)-in-awaiting-changes
    - 5/awaiting-reviewer(s)-response
    - 6/approved
```

The change to the code is a guard in `process_adding_labels`, which checks the setting before it calls `issue_labels`. So a responder without the setting makes no extra GitHub call, and its existing specs need no new stubs. Reverse labeling also goes through `process_adding_labels`, so the guard applies there too. No responder uses both, so no behavior changes.

Rejected alternatives:

- **Add only if `0/editorial-team-prep` is present.** The config would be shorter, but buffy would stop adding `1/` to every submission that lacks `0/`. That covers submissions opened before ropensci/software-review-meta#135, and those whose `0/` label was removed by hand.
- **Treat add/remove as a transition.** Adding only when a `remove_labels` label is present would change every responder.
- **A ropensci-only `assign_editor` subclass.** It takes more code than the guard.
- **Drop `1/editor-checks` from `assign_editor`.** That would undo buffy#104's automation.

## Steps, test first

In `ropensci-org/buffy`, branch `97_keep-stage-when-reassigning-editor` off `origin/ropensci`. Run specs with `bundle exec rspec`, using the [dev environment](../../ropensci-org/buffy/2026-10-24-buffy-dev-environment.md). Each cycle adds one test, sees it fail, and then writes only the code that test needs. The outer test replays #805 and stays red while the inner cycles build the setting.

### Where the tests go

| Test | File | Why there |
| --- | --- | --- |
| #805 replay; `0/` guard | `spec/responders/ropensci/assign_editor_keeps_stage_spec.rb` (new) | They test ropensci's production config. `assign_editor_responder_spec.rb` tests the generic responder with made-up params, and the only other production-config spec (`submissions_trigger_external_services_spec.rb`) covers opening a submission. The new file follows that spec's pattern: one production scenario per file. |
| The setting skips `add_labels`; no extra GitHub call without it | `spec/responder_spec.rb`, a new `context` inside `labeling` / `#process_adding_labels` | The guard goes into `Responder#process_adding_labels`, which this block already tests. The context sets its own params, so the block's existing examples keep theirs. |

`assign_editor_responder_spec.rb` gets no new tests, because `AssignEditorResponder` doesn't change. Both production-config specs have their own copy of the `production_config` helper. Two copies are cheap, and moving it to `spec/support/` would change an unrelated spec, so it waits for a third copy.

### Cycles

1. **Outer red: replay #805.** In the new spec, on an issue labeled `2/seeking-reviewer(s)`, `assign @new-editor as editor` must assign the editor and add no label. It fails today. The same file has a guard: at `0/editorial-team-prep`, the command adds `1/editor-checks` and removes `0/`. The guard passes today and must stay green, so that step 4 can't list the wrong stages.
2. **Inner cycle: the setting skips `add_labels`.**
   - Red: in the new `responder_spec.rb` context, set `add_labels_unless_labeled`, and have `issue_labels` return a listed label. Expect no `label_issue` call.
   - Green: in `Responder#process_adding_labels`, return early when `issue_labels` includes a label listed in the setting.
3. **Inner cycle: a responder without the setting makes no extra GitHub call.**
   - Red: in the same context, without the setting, expect `issue_labels` never to be called. Step 2's minimal code calls it every time, so this test fails.
   - Green: check that the setting is present before calling `issue_labels`.
4. **Outer green: config.** Add `add_labels_unless_labeled` (stages `2/` to `6/`) to `assign_editor` in `config/settings-production.yml`. Step 1 now passes, and the guard is still green.
5. **Refactor**, if the guard reads poorly. Then run the full suite with no failures. The existing example "should label issue with defined labels" already covers adding labels when the setting is absent.
6. **Docs:** add the setting to `docs/labeling.md`, in one sentence and one example.
7. **Wiki, after the merge:** the wiki branch only sees merged code, so refresh it then, following the [working-a-feature loop](../../../concepts/codebase-wiki-setup.md#working-a-feature-eg-buffy142). The labeling text lives in `concepts/responder.md`.
8. Draft the PR to `ropensci` (not the default branch, so close #97 by hand). Paste each red and green output into the PR.

Tests use made-up names such as `@new-editor`, not people from the issue.

## Verify after deploy

On a test issue in `ropenscilabs/statistical-software-review`: run `seeking reviewers`, then reassign the editor, and confirm that `1/editor-checks` doesn't come back. On software-review, the dashboard's multiple-stages list should stay empty after the next real reassignment.

## Side finding (separate issue, not this PR)

In production, `assign_editor` configures `external_service:` (the reviewbot `deactivate_search` call), but `AssignEditorResponder` reads only `params[:external_call]`, so that call never runs. Confirm it (roreviewapi logs) before filing.

## Comment on #126

````markdown
Yes, wrong repo, thanks. This is ropensci-org/buffy#97, so I'll close this one as a duplicate and work there.
````

## Comment on buffy#97

````markdown
This happened again in ropensci/software-review#805: after `seeking reviewers`, reassigning the editor re-added `1/editor-checks`, and the dashboard flagged the issue as having multiple stages (ropensci/software-review-meta#126).

I'd like to add an opt-in labeling setting, `add_labels_unless_labeled`: if the issue already has any of the listed labels, the responder skips `add_labels`. `assign_editor` would list the stages from `2/` to `6/`, so reassigning an editor keeps the current stage. Unlike `if: labels:`, it never rejects the command.
````

## Progress

### 2026-12-31: step 1 red

The spec (untracked, not committed) has one example:

```
Assigning an editor keeps the review stage
  doesn't add 1/editor-checks to a submission seeking reviewers (FAILED - 1)
       expected `[["1/editor-checks"]].empty?` to be truthy, got false
1 example, 1 failure
```

A second example, at `0/editorial-team-prep` the command adds `1/editor-checks` and removes `0/`, was added back at maurolepore's request. It already passes, so it's a guard, not a red test: it must stay green through every cycle, which proves the fix leaves the first assignment alone.

A failed `have_received` prints the whole responder, and its settings held values that the production config's ERB read from the shell environment (`AIRTABLE_API_KEY` among them). The spec now renders the config with `stub_const("ENV", {})` (`c39101f`), so no real secret reaches the responder: a check with a fake key found it only without the stub. The spec still records label calls in plain arrays, because failures read better that way. `submissions_trigger_external_services_spec.rb` keeps the exposure; fixing it belongs in a separate change.

### 2026-12-31: green

The TDD stages, on top of `origin/ropensci`:

| Commit | Stage | Full suite |
| --- | --- | --- |
| `e1c0c65` | Red: #805 replay (maurolepore) | 1 failure, the new test |
| `fb75562` | Guard: `0/` to `1/` (maurolepore) | same |
| `2d4bbf4` | Green for #805: guard in `process_adding_labels`, plus the setting on `assign_editor` | 952 examples, 3 failures |
| `d17af20` | Green: look up labels only when the setting is set | 952 examples, 0 failures |

This departs from the cycles above. The guard was written straight from the outer test, so step 2's unit test never ran red. Step 3's red came from three existing `label_command_responder_spec.rb` examples (lines 44, 51, 93): the unconditional `issue_labels` call broke them, so no new test was needed. The generic setting has no unit test in `responder_spec.rb` yet, and one written now would pass on arrival. Steps 6 to 8 (docs, wiki, PR) are open.

### 2026-12-31: docs and PR draft

`0b7a9c1` adds the setting to `docs/labeling.md`, with an example. The branch has five commits, one per TDD stage, so the PR can't take its title and body from a single commit. Open it with `--title` and `--body-file` instead of `--fill`. The branch keeps its name, `97_keep-stage-when-reassigning-editor`.

## PR draft

Repo: `ropensci-org/buffy`, base `ropensci` (not the default branch `main`, so close #97 and software-review-meta#126 by hand after merging). Draft, assigned to maurolepore. Not pushed. Merge with **Squash and merge**: two commits are deliberate red stages that fail the suite, and the squashed commit takes the PR text as its message.

Title: Keep the review stage when reassigning an editor

````markdown
Relates to:
- Closes #97
- ropensci/software-review-meta#126
- https://github.com/ropensci/software-review/issues/805#event-36924467327

---

Reassigning an editor no longer moves a submission back to `1/editor-checks`, so the dashboard stops listing it as having multiple stages.

Responders get a new labeling setting, `add_labels_unless_labeled`: if the issue already has any of the listed labels, the responder adds none of its `add_labels`. `assign editor` lists the stages from `2/seeking-reviewer(s)` to `6/approved`. Unlike `if: labels:`, the setting never rejects the command, so the editor is still assigned.

A new test replays ropensci/software-review#805 against the production config, and a second checks that the first assignment still moves a submission from `0/editorial-team-prep` to `1/editor-checks`.

Before the fix:

```
bundle exec rspec spec/responders/ropensci/assign_editor_keeps_stage_spec.rb
2 examples, 1 failure
```

After:

```
bundle exec rspec spec/responders/ropensci/assign_editor_keeps_stage_spec.rb
2 examples, 0 failures

bundle exec rspec
952 examples, 0 failures
```

I'll merge after a review. After the deploy I'll try it on a test issue in ropenscilabs/statistical-software-review: seek reviewers, then reassign the editor, and check that `1/editor-checks` doesn't come back. I'll also watch the next real reassignment. If something goes wrong I'll revert.
````

### 2026-12-31: critical review

The branch has eight commits; full suite 952 examples, 0 failures. Fixed after the review: the docs said labeling takes "two keys", the comment on `process_adding_labels` didn't mention the skip (`4385d65`), and the spec no longer loads real secrets (`c39101f`). Weighed and skipped:

- **The guard also applies when a responder undoes its labels.** No responder sets it, and skipping an earlier stage on undo is arguably right, so a doc caveat would be noise.
- **Unit tests in `responder_spec.rb`.** The production spec exercises both branches of the guard, and three `label_command_responder_spec.rb` examples catch an extra label lookup. New tests would pass on arrival. Add them if the setting goes upstream to openjournals/buffy.
- **Proposing the setting upstream.** Upstream last touched `responder.rb` on 2026-01-21, so conflicts are unlikely. Decide after this merges.
- **The typo in `fb75562`.** Squash-merging replaces it.
