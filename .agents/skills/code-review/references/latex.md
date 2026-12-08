# LaTeX / expl3 package review

Apply these checks to changes in `exammetadata.sty` and related TeX package source. Report findings with the severity scale in [findings.md](findings.md).

## Package surface

- Public commands stay the `m*` wrappers and `\AssessmentSetup` unless the change deliberately extends the documented API.
- Ordinary `exam` commands (`\question`, `\part`, `\choice`, …) must remain typesetting-only and not start exporting metadata unless the README and fixtures are updated for that intentional change.
- Prefer extending existing key sets (`em/assessment`, `em/question`, `em/item`, `em/choice`) over parallel key namespaces.
- Prefer `\em_emit:nnn`, `\em_inherit:NNN`, `\em_save:NNN`, and `\em_write:` over duplicating TSV write logic.
- Keep the `% x-release-please-version` annotation on the `\ProvidesExplPackage` version line so release PRs can bump it with `version.txt`.

## expl3 style

- Keep package code under `\ExplSyntaxOn` … `\ExplSyntaxOff` with `\endinput` at the end, matching the current file.
- Use existing naming (`\g_em_…`, `\l_em_…`, `\em_…:`) rather than inventing a second prefix.
- Prefer `expl3` primitives already used nearby (`\tl_…`, `\keys_…`, `\iow_…`, `\NewDocumentCommand`) over mixing in unrelated legacy styles without need.
- Avoid introducing LuaTeX-only features; this package targets pdfLaTeX.

## Metadata behaviour

- `outcomes`, `difficulty`, and `type` inherit down the question/part hierarchy; notes do not inherit.
- Marks arguments are optional; unmarked parents with marked children should omit their own points.
- Question and part notes are only emitted when the corresponding item has marks (current 0.2.x rule). Do not silently change that without docs and fixtures.
- Choice rows emit zero-mark records with `correct=true/false` and inherit question metadata.
- `\AssessmentSetup` remains required; opening the TSV only after setup succeeds.

## TSV contract

Documented fields: `assessment`, `version`, `question`, `id`, `kind`, `path`, `marks`, `outcomes`, `difficulty`, `type`, `notes`, `correct`.

- Do not reorder, rename, or drop columns without a documented migration.
- Keep values plain text suitable for TSV; do not introduce unescaped tabs/newlines in metadata.
- Kind values stay `question`, `part`, `subpart`, `subsubpart`, or `choice` unless the README and consumers are updated together.

## Tests

- Behaviour changes need a failing-then-passing `pdflatex` fixture and expected TSV/log check. Extend `example.tex` when that already covers the surface; otherwise add a minimal fixture.
