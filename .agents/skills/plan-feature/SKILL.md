---
name: plan-feature
description: Research the exammetadata package repo and write a persisted implementation plan for a substantial feature, enhancement, refactor, complex bug fix, or architectural change. Use when the user runs /plan-feature or asks for an implementation plan before coding. Do not use it for trivial edits, and do not start implementation.
---

# Plan feature

Produce a plan and stop for human review. Do not edit package source.

Skip this skill for trivial work: an isolated bug fix, typo, small documentation tweak, simple example update, or other task that follows one existing pattern and does not change export contracts, public macros, or architecture. Those go to [implement-feature](../implement-feature/SKILL.md). If the user explicitly ran `/plan-feature` on work that is trivial, say so and write the planning files only after they confirm they still want a plan.

## Workflow

1. Understand the requested work. Read `.ai/requirements/<feature-slug>.md` when it exists, and any requirements file the user names.
2. Inspect the repository enough to see how this area actually works. Cover the items in [What to inspect](#what-to-inspect) that are relevant. Record discoveries while you go.
3. Read matching architecture docs in `readme/architecture/` and relevant ADRs in `readme/adr/` when those directories exist. Skip `README.md` and `TEMPLATE.md` in those folders. Always read the project `README.md`.
4. Distinguish discoveries, requirements, assumptions, decisions, and open questions. Do not invent a requirement that the request and the requirements file do not support. Label assumptions as assumptions.
5. Write the planning files. Follow `.ai/README.md`.
6. Review the plan against [Before finishing](#before-finishing).
7. Set `Status: Draft` and stop. Ask the human to run `/review-plan` or to approve the plan. Do not implement it.

## What to inspect

Look for the relevant subset of:

- Package source `exammetadata.sty` (expl3 keys, emit helpers, public `m*` macros, `\AssessmentSetup`)
- Usage fixture `example.tex` and its export `example.questions.tsv`
- Project `README.md` (public command surface, TSV fields, caveats)
- Existing similar implementations and patterns to reuse inside the sty file
- Adjacent verification fixtures (minimal `.tex` documents, expected TSV snippets) when present
- Docs in `readme/`, ADRs in `readme/adr/`, when those directories exist

Record reusable patterns. Prefer extending an existing abstraction when it already covers the case. Note architectural implications, edge cases (inheritance, marks-only emission, choice rows), task dependencies, and missing requirements.

## Files to write

Create `.ai/plans/<feature-slug>/` and write:

- `findings.md` — research for a later agent, not a short summary. Include relevant files, existing implementations, architectural patterns, export/macro contracts, verification fixtures, reusable code, constraints, and potential problems.
- `plan.md` — the proposed approach
- `checklist.md` — concrete tasks

Also write `decisions.md` when the plan makes a choice a later reader would otherwise have to reverse-engineer. Do not create empty `progress.md`, `decisions.md`, or `verification.md` files.

`plan.md` starts with `Status: Draft`. Use later statuses only as the workflow changes them: `Reviewed`, `Approved`, `Implementing`, `Done`.

Include these sections in `plan.md` when they are relevant. Omit a section that does not apply rather than filling it with filler:

- Objective
- Scope
- Out of scope
- Architectural approach
- Affected areas (sty macros, keys, emit helpers, README, example fixture)
- Affected files and modules
- Public macro / key changes
- TSV / export contract changes
- Documentation changes
- Testing strategy (failing fixture or TSV expectation first for behaviour changes)
- Migration and backwards compatibility
- Security considerations (file output paths, shell escape)
- Relevant ADRs and architecture docs
- Open questions
- Assumptions

`checklist.md` uses tasks that can be completed and verified on their own. Group them by area, and include only groups that apply. For behaviour changes, put failing-fixture tasks before implementation tasks:

```markdown
## Tests

- [ ] Add failing pdflatex fixture / expected TSV check for ...

## Package

- [ ] Update ...

## Docs / example

- [ ] Update ...

## Verification

- [ ] Run `pdflatex` on `example.tex` and any new fixtures; compare TSV output

## Delivery

- [ ] Commit on `cursor/iss-<number>-<brief-description>` (or `cursor/<brief-description>` when there is no issue) and open a pull request into `main` that describes the changes. Do not merge it.
```

## Before finishing

Check that:

- The plan is internally consistent
- Each requested requirement is represented, or explicitly out of scope
- The plan follows existing repository conventions
- Relevant verification is identified next to the behaviour it covers, with a failing-fixture-first order for behaviour work
- Relevant ADRs and architecture docs were considered when present
- Dependencies between tasks are explicit
- Open questions that would change the approach are visible

If a requirements file is missing and the request is still ambiguous, write the questions into `plan.md` and say that `/requirements` should be run before implementation. Do not invent the missing requirements.

## Related

- Requirements: [requirements](../requirements/SKILL.md)
- Plan review: [review-plan](../review-plan/SKILL.md)
- Implementation: [implement-feature](../implement-feature/SKILL.md)
- Full pass: [runthrough-feature](../runthrough-feature/SKILL.md)
- Paths: `.ai/README.md`
