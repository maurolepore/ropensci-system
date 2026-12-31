---
type: Plan
status: draft
description: "Issue draft: buffy matches full submissions by the 0/editorial-team-prep label instead of per-language submission-type regexes."
---
# Detect full submissions by label, not submission type

Filed as [ropensci-org/buffy#176](https://github.com/ropensci-org/buffy/issues/176), assigned to maurolepore.

Depends on [the template-label issue](../../ropensci/software-review-meta/135_label-full-submissions-and-point-to-pre-submissions.md) being live first: if buffy switches before the templates add the label, it stops recognizing new full submissions.

Today's production config (`ropensci` branch) matches the submission type in the welcome responder with `Standard|Estándar|Padrão|Stats` and in `initial_values` with `Standard|Estándar|Stats`. The template values are `Standard` (A), `Estándar` (D), `Stats` (F) and `Padrão` (I). Buffy's generic `if: labels:` condition works for every responder (`meet_conditions?` in `app/lib/responder.rb`).

Optional cleanup to raise in the PR: template F is the only stats full-submission template, so it could also set `stats`, and the `submission_stats` responder could go.

## Issue draft

Repo: `ropensci-org/buffy` · Assignee: `maurolepore`

Title: Detect full submissions by label, not submission type

````markdown
Relates to:
- ropensci/software-review-meta#135
- https://github.com/ropensci-org/buffy/pull/162
- https://github.com/ropensci-org/buffy/blob/d927b5ed40ac48487c9977a51c2302c726092744/config/settings-production.yml#L286

---

Buffy recognizes a full submission by matching its submission type against a list of names, one per language. The lists drift: #162 added the missing Portuguese `Padrão` to the welcome step, but the initial-values step still lacks it, so Portuguese full submissions skip that step, including its warnings for an empty author or repository.

Once ropensci/software-review-meta#135 makes every full-submission template add `0/editorial-team-prep`, buffy could match that label instead, as it already matches `0/presubmission` for pre-submissions. This needs ropensci/software-review-meta#135 to be live first.
````

## PR draft

Repo: `ropensci-org/buffy`, targeting `ropensci` (not the default branch, so `Closes` is ignored: close #176 by hand after merging). Local branch `176_detect-full-submissions-by-label`, commit `5d0853a` (message = this PR draft), not pushed. Full suite: 958 examples, 0 failures. Merge only after the templates PR for software-review-meta#135 is merged.

Title: Detect full submissions by label, not submission type

````markdown
Relates to:
- Closes #176
- ropensci/software-review-meta#135
- #162

---

Buffy now recognizes full submissions by their `0/editorial-team-prep` label, as it already recognizes pre-submissions by `0/presubmission`. Portuguese full submissions now also get their initial values filled in and checked, which the old list of submission types missed.

The tests now cover a full submission in every language, and one without the label, which buffy ignores. On the old config, the same tests fail for exactly those two cases:

```
bundle exec rspec spec/responders/ropensci/submissions_trigger_external_services_spec.rb
13 examples, 0 failures
```

I'll merge only after the templates add the label (ropensci/software-review-meta#135); before that, buffy would stop welcoming new full submissions. After merging I'll watch the deploy and the next full submission for the welcome and the initial values. If something fails I'll revert.
````
