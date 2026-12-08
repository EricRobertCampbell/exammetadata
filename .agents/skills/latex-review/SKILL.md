---
name: latex-review
description: Review exammetadata.sty and related TeX/expl3 changes for public-macro consistency, inheritance, TSV emission, and expl3 style. Use when the user runs /latex-review, or when /code-review reviews package source changes.
---

# LaTeX review

Apply this skill to changes in `exammetadata.sty` and other TeX/expl3 package source.

Read and apply:

- [findings.md](../code-review/references/findings.md)
- [latex.md](../code-review/references/latex.md)

## What to review

- Public `m*` wrappers and `\AssessmentSetup` stay consistent with neighbouring macros
- Shared emit/inherit/save helpers are reused instead of duplicated
- Inheritance for `outcomes` / `difficulty` / `type`, and non-inheritance for notes
- Marks-only emission rules for questions/parts
- Choice export (`correct`, zero marks, inherited question metadata)
- TSV column order and kind/path conventions
- pdfLaTeX compatibility (no new LuaTeX-only dependency)
- expl3 naming and `\ExplSyntaxOn` boundaries match the existing file

## Output

Follow [findings.md](../code-review/references/findings.md).
