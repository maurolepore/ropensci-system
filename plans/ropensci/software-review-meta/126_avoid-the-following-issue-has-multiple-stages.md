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

In `ropensci-org/buffy`, branch `97_keep-stage-when-reassigning-editor` off `origin/ropensci`. Run specs with `bundle exec rspec`, using the [dev environment](../../ropensci-org/buffy/2026-10-24-buffy-dev-environment.md).

1. **Red: replay #805 against the production config.** Add `spec/responders/ropensci/assign_editor_keeps_stage_spec.rb`, built like `submissions_trigger_external_services_spec.rb`: it builds `AssignEditorResponder` from `settings-production.yml` and stubs `issue_labels`. It has two examples:
   - The issue has `2/seeking-reviewer(s)`: `assign @x as editor` assigns the editor, and `label_issue` is not called.
   - The issue has `0/editorial-team-prep`: `label_issue` gets `["1/editor-checks"]`, and `0/editorial-team-prep` is removed.

   Run it and confirm that the first example fails and the second passes. The failure proves that the spec reproduces the bug.
2. **Red: unit spec for the setting.** In `spec/responder_spec.rb`, in the `labeling` / `#process_adding_labels` block, add three examples:
   - A listed label is present: no `label_issue` call.
   - No listed label is present: labels are added.
   - The setting is absent: `issue_labels` is never called.

   Run them and confirm that the first fails.
3. **Green: implement the guard** in `Responder#process_adding_labels`, plus a reader for the setting, built like `labels_to_add`. Run steps 1–2 and see them pass.
4. **Green: config.** Add `add_labels_unless_labeled` to `assign_editor` in `config/settings-production.yml`. Step 1's first example passes only now. Step 3 alone doesn't make it pass, which shows that the config change is needed too.
5. Run the full suite with no failures.
6. **Docs:** add the setting to `docs/labeling.md`, in one sentence and one example.
7. **Wiki:** update labeling in `ropensci-org/buffy-wiki/` (`concepts/responder.md`).
8. Draft the PR to `ropensci` (not the default branch, so close #97 by hand). Paste the red-then-green spec output into the PR.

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

Branch `97_keep-stage-when-reassigning-editor` off `origin/ropensci` (`d927b5e`); `spec/responders/ropensci/assign_editor_keeps_stage_spec.rb` is untracked and not committed. Output:

```
Assigning an editor keeps the review stage
  doesn't add 1/editor-checks to a submission seeking reviewers (FAILED - 1)
  moves a submission from 0/editorial-team-prep to 1/editor-checks

  1) ... Failure/Error: expect(@added).to be_empty
       expected `[["1/editor-checks"]].empty?` to be truthy, got false

2 examples, 1 failure
```

The spec records label calls in plain arrays instead of using `have_received`. A failed `have_received` prints the whole responder, and its settings hold values that the production config's ERB reads from the shell environment (`AIRTABLE_API_KEY` among them). `submissions_trigger_external_services_spec.rb` has the same exposure if one of its `have_received` expectations fails. Any spec that loads `settings-production.yml` should avoid matchers that print the responder.
