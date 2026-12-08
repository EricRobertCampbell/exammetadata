---
name: docs-review
description: Review exammetadata README, example.tex, and related documentation changes for accuracy against the package surface and TSV contract. Use when the user runs /docs-review, or when /code-review reviews documentation or example changes.
---

# Docs review

Apply this skill to changes in `README.md`, `example.tex`, `example.questions.tsv` when tracked as a golden export, and docs under `readme/` when present.

Read and apply:

- [findings.md](../code-review/references/findings.md)
- [docs.md](../code-review/references/docs.md)

## What to review

- Documented commands and TSV fields match `exammetadata.sty`
- Inheritance, marks-only notes, and choice-export rules stay accurate
- Install and `pdflatex` instructions remain correct
- `example.tex` still demonstrates the public surface
- Golden `example.questions.tsv` is refreshed when behaviour changes and that file is tracked
- Architecture/ADR docs update in the same change when invariants change

## Output

Follow [findings.md](../code-review/references/findings.md).
