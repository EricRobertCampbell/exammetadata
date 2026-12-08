---
name: general-review
description: Review an exammetadata package diff for correctness, regressions, error handling, maintainability, and docs consistency. Use when the user runs /general-review, or when /code-review includes the general quality pass.
---

# General review

Review the diff for defects that are not specific to LaTeX package conventions, documentation, security, or test conventions. Those domains have their own skills. Read [findings.md](../code-review/references/findings.md) and use it for every finding.

## What to review

- Correctness and edge cases
- Regressions in neighbouring behaviour
- Error handling
- Significant performance problems (unusual for this package; flag pathological expansion or unbounded I/O)
- Unnecessary complexity, duplication, and dead code
- Consistency with existing project patterns in this expl3 / exam-class wrapper package
- Whether a new abstraction is justified by a real repeated case
- Whether a one-off special case ignores an existing shared helper that would be clearer and no harder to use

Prefer named helpers over copy-pasted emit logic.

Order internal helpers from general to specific when adding new ones. If helper A calls helper B, define A first and B after it when practical.

When the diff touches package source, also apply [latex.md](../code-review/references/latex.md). When it touches docs or examples, also apply [docs.md](../code-review/references/docs.md). The matching specialized skill covers the domain checklist; do not repeat those findings here when `/code-review` is running both.

## Architecture docs

Architecture docs live in `readme/architecture/` when that directory exists. Match them to the diff before finishing.

1. List `readme/architecture/*.md`. Skip `README.md` and `TEMPLATE.md`.
2. Read frontmatter only. Keep a doc when any `paths` glob matches a changed file.
3. Read each matching doc in full. Check the diff against its purpose, invariants, and flow.
4. If the directory is missing or nothing matches, say so. Do not invent an architecture constraint.
5. If the diff contradicts a doc, report it as High. If the diff deliberately changes the documented behaviour, the same change must update that architecture doc. Report a missing update as Medium.

Also check `README.md`.

## ADRs

ADRs live in `readme/adr/` when that directory exists. Follow `readme/adr/README.md` when present.

- If the diff contradicts an Accepted ADR, report that as High and point at the ADR.
- A deliberate change to that decision needs an ADR update (or a superseding ADR) in the same change.
- Skip `README.md` and `TEMPLATE.md` when scanning for constraints.
- If the directory is missing, say so and continue.

## Under-generalized and over-built changes

Flag a change as Medium when all of the following are true:

- A more general approach is equally understandable, or easier to understand
- It matches an existing abstraction and reduces duplication
- The extra implementation, test, and maintenance cost is small
- Similar code or a neighbouring feature shows the general form will actually be reused

Do not request a new framework, plugin system, or configurable abstraction for a hypothetical future requirement.

## Output

Follow [findings.md](../code-review/references/findings.md).
