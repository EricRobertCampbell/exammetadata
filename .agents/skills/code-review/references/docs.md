# Documentation and example review

Apply these checks to changes in `README.md`, `example.tex`, architecture/ADR docs when present, and author-facing comments that describe public behaviour. Report findings with the severity scale in [findings.md](findings.md).

## README

- Public commands, TSV fields, inheritance rules, and caveats stay accurate for the shipped `exammetadata.sty`.
- Installation and build instructions remain runnable (`pdflatex`, project-local or texmf install).
- Do not document LuaTeX-only workflows; the package targets pdfLaTeX.
- Version mentions in the README title/banner should match `version.txt` / `.release-please-manifest.json`. Keep the `<!-- x-release-please-version -->` annotation on the README version line so release-please can bump it.
- Do not hand-edit release versions on `main` outside a release-please PR unless recovering from a broken release.

## Example fixture

- `example.tex` should demonstrate the documented public surface without relying on undocumented macros.
- After behaviour changes that affect export, recompile and refresh committed `example.questions.tsv` when that file is tracked as the golden export.
- Example metadata should stay plain text (no literal tabs/newlines in notes) so the TSV stays readable.

## Architecture and ADRs

- When `readme/architecture/` or `readme/adr/` exists, intentional behaviour changes update matching docs in the same change.
- Do not invent architecture docs for trivial wording fixes.

## Tone and scope

- Keep docs concise and operational. Prefer concrete commands and field lists over speculative roadmaps.
- License text in `LICENSE` is GPLv3; do not replace or relicense without an explicit user request.
