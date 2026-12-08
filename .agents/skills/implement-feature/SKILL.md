---
name: implement-feature
description: Implement an exammetadata package feature, enhancement, bug fix, refactor, or other code change using failing-fixture-first verification when behaviour changes, and using a plan directory when one exists. Use when the user runs /implement-feature or asks to implement a change. For substantial work with no plan, stop and recommend /plan-feature. For a material conflict between the plan and the repo, stop for human confirmation.
---

# Implement feature

This is the general implementation skill for features, enhancements, bug fixes, refactors, and other normal development. Do not create a separate implementation path per change type.

## Choose the weight of process

Use a plan when the work is a new feature, a cross-cutting change, a public-macro or TSV contract change, an architectural change, or a request whose requirements are still unclear.

For an isolated bug fix, typo, small documentation tweak, simple example update, or straightforward maintenance task:

- Do not create `.ai/plans/` or `.ai/requirements/`
- Follow steps 1 through 8 and 10 through 13 below. Skip step 9. There is no checklist or status to update
- If the task turns out to need public-macro, TSV-contract, or architectural decisions, stop and recommend [plan-feature](../plan-feature/SKILL.md)

For substantial work with no plan, recommend `/plan-feature` and stop. Continue without a plan only when the user explicitly says to.

## When a plan exists

The planning directory `.ai/plans/<feature-slug>/` is the source of truth. Read:

- `findings.md`
- `plan.md`
- `checklist.md`
- `plan-review.md` when present
- `decisions.md` when present
- Relevant ADRs in `readme/adr/` and architecture docs in `readme/architecture/` when those directories exist
- Any other docs the plan names

The user's request to implement records approval: set `Status: Approved`, then `Implementing`, and note the date in `plan.md`. If `plan-review.md` lists blocking issues and the user has not accepted them, show those issues and wait for confirmation before editing package source.

Update `checklist.md` as work is verified, not merely written. Add tasks the plan missed. Do not delete a cancelled task; mark it cancelled and say why.

Do not follow the plan when the repository contradicts it. Use [Contradictions](#contradictions).

## Git base branch

The repo's integration branch is `main`. When creating a feature branch for implementation work:

1. Fetch and update local `main` from `origin/main`.
2. Create the feature branch from `main` (for example `git checkout -b cursor/iss-12-choice-notes-export main`). Name it as in [Branches and commits](#branches-and-commits).
3. When the work is complete, open the pull request with `main` as the base branch. The description states what changed and why.

Do not branch from or target another long-lived branch unless the user explicitly asks for that.

## Failing-fixture-first development

For any change that alters behaviour (feature, bug fix, or logic refactor), implement with a failing verification first:

1. **Identify the behaviour** to lock in (acceptance criteria, bug reproduction, or plan test tasks).
2. **Write or extend a minimal `.tex` fixture** that exercises the behaviour, and state the expected TSV rows, PackageError, or log outcome. Prefer a small dedicated fixture next to the change when practical; otherwise extend `example.tex` when that already covers the surface. Reuse existing fixtures when they already target the same macros.
3. **Compile with `pdflatex` and confirm the check fails** for the right reason. If it already matches the desired outcome before the fix, the fixture is not covering the gap — rewrite it.
4. **Only then** change `exammetadata.sty` (or related docs/fixtures) to make the check pass.
5. **Refactor** if needed while keeping verification green.
6. **Re-run** `pdflatex` on the affected fixtures (and `example.tex` when the public surface changed) before calling the work done.

Skip the failing-fixture-first sequence only when the change cannot hide a logic regression — for example pure README wording with no behavioural claim, or LICENSE text. If unsure, write the fixture.

Do not implement package behaviour and only invent verification afterwards.

## Workflow

1. Understand the task.
2. Read planning artifacts when they exist.
3. Read relevant ADRs in `readme/adr/` before making an architectural choice, when that directory exists. Skip `README.md` and `TEMPLATE.md` there. Also read matching docs in `readme/architecture/` and project READMEs when relevant.
4. Inspect the existing implementation and match its patterns. Package conventions are in [latex.md](../code-review/references/latex.md). Documentation conventions are in [docs.md](../code-review/references/docs.md).
5. Apply [Failing-fixture-first development](#failing-fixture-first-development): write the failing fixture first for behaviour changes, then implement.
6. Implement incrementally. Keep shared emit/key helpers in `exammetadata.sty` and prefer extending `\em_emit:nnn`, inheritance helpers, and existing key sets over parallel paths.
7. Run the relevant checks: `pdflatex` on fixtures / `example.tex`, and inspect `.questions.tsv` / log output.
8. Review the resulting diff against the plan, when one exists, and the conventions above.
9. When a plan directory exists, update `checklist.md` as work is verified, not merely written, and record commands and results in `verification.md`. Add tasks the plan missed. Do not delete a cancelled task; mark it cancelled and say why.
10. Verify the behaviour. Say what was not verified if a compile environment is unavailable.
11. Apply [ADR consideration](#adr-consideration) and [Doc consideration](#doc-consideration).
12. A change that alters a documented invariant or public surface updates `README.md` and/or the matching doc under `readme/architecture/` (when present) in the same change.
13. When a plan directory exists and its checklist is complete, set `Status: Done`.
14. Push the branch and open a pull request into `main`, as in [Branches and commits](#branches-and-commits). Leave it open. Do not merge it.
15. Summarize what changed, what was verified, and any remaining risk. The next step is [code-review](../code-review/SKILL.md).

Do not claim the task is complete because the code was written. Behaviour changes are incomplete until the new fixtures failed first, then passed with the implementation.

When you create a branch or a commit, follow [Branches and commits](#branches-and-commits).

## Branches and commits

Name a new implementation branch:

```text
cursor/iss-<number>-<brief-description>
```

`<number>` is the GitHub issue number. `<brief-description>` is a short lowercase kebab-case summary. Example: `cursor/iss-12-choice-notes-export`. When there is no issue number, use `cursor/<brief-description>`. This matches `.cursor/rules/issue-branches.mdc`.

Write each commit with the [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) formula. release-please opens the release pull request on `main` from these messages. `feat` bumps the minor version while below 1.0.0 (`bump-minor-pre-major`), `fix` bumps the patch version, and other types such as `chore` and `docs` do not open a release. See `release-please-config.json` and [ADR 0001](../../../readme/adr/0001-release-please.md).

```text
<type>[optional scope]: <description>

[optional body]

[optional footer]
```

Use a type such as `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, or `chore`. When you include a scope, wrap it in parentheses. Keep the description in the imperative mood.

When the commit closes an issue, make the last line of the message `Closes #<number>`.

```text
fix: emit choice notes only with marked parents

Align choice export with the marks-only emission rule for parent notes.

Closes #12
```

When the work is complete, push the branch and open a pull request into `main`. The pull request description states what changed and why. When the work closes an issue, end the description with `Closes #<number>`. Leave the pull request open for review. Do not merge it.

## Contradictions

If repository reality materially contradicts the plan, do not silently adapt and continue.

Examples: an expected helper is missing or means something else, the planned architecture conflicts with the sty file, requirements are incomplete, complexity is materially different, a different existing abstraction should be reused, or the scope has changed.

1. **Document the discovery** in `findings.md`. Record a decision in `decisions.md` when you are proposing one.
2. **Update** `plan.md` and `checklist.md`. Keep the previous reasoning under `## Revisions` with the date and why it changed.
3. **Classify the impact.** This repo has no separate impact scale, so use:
   - **minor** — a detail is wrong, and the approach, scope, and architecture still hold. Record it and continue.
   - **moderate** — the approach changes, and the objective and architecture still hold. Stop for confirmation.
   - **major** — scope, requirements, architecture, or the reuse target is wrong. Stop, and recommend `/plan-feature` again.
4. **Present the discrepancy** in this form:

```text
Plan assumption:
...

Repository reality:
...

Impact:
...

Proposed approach:
...

Why the plan may need to change:
...

Recommendation:
- continue
- revise plan
- re-run /plan-feature
```

5. **Wait** for human confirmation before continuing when the impact is moderate or major. Do not unilaterally redefine the implementation.
6. **Re-plan** when the discrepancy is major. Say that a new `/plan-feature` pass is preferable to patching an inaccurate plan.

## Doc consideration

After the implementation, ask: did this work change a documented invariant (public macros, TSV fields, inheritance, marks-only emission, AssessmentSetup requirements)?

If yes, update the matching project or architecture doc in the same change. If no, do not invent documentation.

## ADR consideration

After the implementation, ask: did this work introduce, materially change, or establish an architectural decision that should be preserved for future developers and AI agents?

If yes, and `readme/adr/` exists, add or supersede an ADR using that folder's README. If the ADR folder does not exist yet and the decision is worth preserving, create it only when the plan or user asked for lasting architecture docs. If no, do not write one. Trivial implementation details do not get an ADR.

Read relevant ADRs before choosing an architecture, not only afterwards.

## Related

- Planning: [plan-feature](../plan-feature/SKILL.md)
- Plan review: [review-plan](../review-plan/SKILL.md)
- Code review: [code-review](../code-review/SKILL.md)
- Full pass: [runthrough-feature](../runthrough-feature/SKILL.md)
- Comment triage: [categorize-comments](../categorize-comments/SKILL.md)
