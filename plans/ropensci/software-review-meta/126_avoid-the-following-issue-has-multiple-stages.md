---
type: Plan
status: draft
description: "assign editor re-adds 1/editor-checks to submissions at a later stage; fix it in buffy (ropensci-org/buffy#97) with an opt-in guard on add_labels."
---
# Avoid "The following issue has multiple stages"

[ropensci/software-review-meta#126](https://github.com/ropensci/software-review-meta/issues/126), assigned to maurolepore. maelle asked "wrong repo?": the bug is in buffy's config and code, and [ropensci-org/buffy#97](https://github.com/ropensci-org/buffy/issues/97) (maelle, 2023, open) already reports it. So the work happens on buffy#97, and #126 closes as a duplicate.

## What happens

On [software-review#805](https://github.com/ropensci/software-review/issues/805) the events were:

| Time (UTC) | Event |
| --- | --- |
| 2026-11-21 13:10 | `seeking reviewers`: `2/seeking-reviewer(s)` added, `1/editor-checks` removed |
| 2026-11-22 13:06 | `assign @HaoZeke as editor` |
| 2026-11-22 13:07 | `1/editor-checks` added again |
| 2026-11-24 13:32 | `1/editor-checks` removed by hand |

The `assign_editor` responder in `config/settings-production.yml` (`ropensci` branch) always adds `1/editor-checks`. Buffy's labeling (`process_adding_labels` in `app/lib/responder.rb`) adds every configured label with no regard to the issue's current labels. The dashboard (`R/reviews.R` in ropensci-review-tools/dashboard) then flags the issue, because it counts more than one `N/` stage label.

Buffy's existing `if: labels:` condition can't fix this: when it fails, the whole command is rejected, but the editor must still be assigned. Only the labeling should be skipped.

## Fix

Add an opt-in labeling setting, `add_labels_unless_labeled`, to buffy's generic labeling: when the issue has any of the listed labels, the responder skips `add_labels`. `remove_labels` still runs. Then the ropensci config lists the later stages:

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

I prefer a list of later stages over "add only if `0/editorial-team-prep` is present". That alternative would also work, but only once ropensci/software-review-meta#135 makes every full submission open with `0/`. The list of later stages also covers submissions that were opened before #135 or that lost the `0/` label by hand.

Rejected alternatives:

- Treating `add_labels`/`remove_labels` as a transition, adding only when a `remove_labels` label is present, would change every responder's behavior.
- A ropensci-only `assign_editor` subclass is more code than a generic setting of a few lines.
- Dropping `1/editor-checks` from `assign_editor` would undo the automation from buffy#104.

### Steps (in `ropensci-org/buffy`, branch `97_skip-stage-label-on-reassign` off `ropensci`)

- [ ] Spec first, in `spec/responders/assign_editor_responder_spec.rb` (or the generic labeling spec, if one exists): with `add_labels_unless_labeled` set and a matching label on the issue, no label is added and `remove_labels` still run; with no matching label, labels are added as today; with the setting absent, behavior is unchanged.
- [ ] Implement in `Responder#process_adding_labels`, reading the labels from `issue_labels`. Reverse labeling (`process_reverse_labeling`) swaps the lists and goes through the same method, so decide whether the guard applies there too. No current responder uses both, so the simplest option is to apply the guard only to forward labeling, and to say so in the docs.
- [ ] Document the setting in `docs/labeling.md`.
- [ ] Add the setting to `assign_editor` in `config/settings-production.yml`.
- [ ] Run the full suite.
- [ ] Update the buffy codebase wiki (`ropensci-org/buffy-wiki/`, labeling in `architecture/responder-framework.md` or `concepts/responder.md`).

### Verify after deploy

On a test issue in `ropenscilabs/statistical-software-review`: move to `2/`, reassign the editor, and confirm that `1/editor-checks` isn't added again. The next real reassignment on software-review should leave the dashboard's multiple-stages list empty.

## Side finding (separate issue, not this PR)

`assign_editor` in production configures `external_service:` (the `deactivate_search` call to reviewbot), but `AssignEditorResponder` reads only `params[:external_call]`. So that call never runs. Confirm with the roreviewapi logs, or with whether pkgmatch search ever gets deactivated, before filing.

## Comment on #126

````markdown
Yes, wrong repo, thanks. This is ropensci-org/buffy#97, so I'll close this one as a duplicate and work there.
````

## Comment on buffy#97

````markdown
This happened again in ropensci/software-review#805: after `seeking reviewers`, reassigning the editor re-added `1/editor-checks` and the dashboard flagged the issue as having multiple stages (ropensci/software-review-meta#126).

I'd like to add an opt-in labeling setting, `add_labels_unless_labeled`: if the issue already has any of the listed labels, the responder skips `add_labels`. `assign_editor` would list the stages from `2/` to `6/`, so reassigning an editor keeps the current stage. The command itself is never rejected, unlike with `if: labels:`.
````
