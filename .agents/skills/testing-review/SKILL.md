---
name: testing-review
description: Review whether an exammetadata change is verified by pdflatex fixtures and TSV/log checks that actually cover the stated behaviour. Use when the user runs /testing-review, or when /code-review reviews a behaviour change.
---

# Testing review

Read [findings.md](../code-review/references/findings.md). A missing test is Medium only when it can hide a regression. Do not require a fixture for a trivial change that cannot hide one (for example pure README wording with no behavioural claim).

## Where verification lives

This repo has no Vitest/npm test runner. Prefer:

- Minimal `.tex` fixtures compiled with `pdflatex`
- Expected `.questions.tsv` rows, PackageError text, or log outcomes
- `example.tex` when it already exercises the public surface under change

Keep fixtures close to the behaviour they lock in. Do not invent a new test framework mid-change; report the gap if a practical harness is missing.

## What to review

- The checks assert the behaviour the change claims, including failure paths (`\AssessmentSetup` missing, inheritance edge cases, choice correctness)
- Fixtures sit next to the work they cover, or extend an existing adjacent fixture for that same surface
- Edge cases called out in requirements, the plan, or the diff
- Regressions in neighbouring export behaviour the diff could disturb
- Checks that pass without exercising the new branch
- Gaps where behaviour has no practical harness; report the gap rather than inventing a new runner mid-change

## Output

Follow [findings.md](../code-review/references/findings.md).
