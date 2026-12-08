# exammetadata v0.3.0 <!-- x-release-please-version -->

Companion metadata exporter for the LaTeX `exam` class; works with pdfLaTeX (no LuaTeX).

Licensed under the [GNU General Public License v3](LICENSE).

## Installation

Copy `exammetadata.sty` somewhere LaTeX can find it, then use `\usepackage{exammetadata}`.

**Project-local (simplest):** put `exammetadata.sty` in the same directory as your `.tex` file.

**Personal texmf tree (reusable):** from the repo root, run:

```bash
make install-local
```

That installs into `$TEXMFHOME/tex/latex/exammetadata/` (`TEXMFHOME` defaults to `~/texmf`). The target runs `texhash` or `mktexlsr` when available; if neither is on your `PATH`, it prints a warning and still leaves the file installed. Remove a personal-tree copy with `make uninstall-local`. Run `make help` for all targets.

Requires a TeX Live install with the `exam` class, `expl3`, and `xparse` (standard on recent TeX Live).

## Build

```bash
make example
```

That runs `pdflatex` on `example.tex` twice. The PDF is the ordinary exam output; `example.questions.tsv` is the metadata export. Behaviour fixtures: `make fixtures`. Auxiliaries: `make clean`.

## Commands

- `\AssessmentSetup{id=...,version=...}` in the preamble (required; the package errors if omitted).
- `\mquestion[marks]{id=...,outcomes={...},difficulty=...,type=...,notes={...},number=...,label={...}}`
- `\mpart[marks]{outcomes={...},difficulty=...,type=...,notes={...}}`
- `\msubpart[marks]{...}`
- `\msubsubpart[marks]{...}`
- `\mchoice{notes={...}}` and `\mcorrectchoice{notes={...}}` inside `choices` or `oneparchoices`.

All marks arguments are optional; use them only for mark-bearing leaf items. A parent question/part containing marked children should omit its own points. Metadata values `outcomes`, `difficulty`, and `type` inherit down the question/part hierarchy. Notes never inherit. Choices inherit question metadata and emit zero-mark rows with `correct=true/false`.

Optional `\mquestion` keys `number` and `label` set the student-facing number and/or printed heading without changing the exam-class `question` counter:

- `number=<integer>` — expand once and freeze (for example `30` or `\inteval{29+\value{nrq}}`). When `label` is omitted, print margin `N.` via `\questionlabel` (and temporarily `\noqformat` for that question). Write `N` in the TSV `question` column for that question and its parts/choices. Blank or non-integer values are a package error.
- `label={...}` — use as a one-shot full-width exam `\qformat` for that question (the package appends `\hfill`). Contents may be anything legal in a `\qformat` body, including colour/font commands such as `\colorbox` and `\textcolor`. `label` alone does not change the TSV `question` column.
- Both set — `label` prints as the full-width heading; `number` is the TSV value.
- Neither set — printing and TSV stay as they are now.
- **Margin vs full-width:** bare `number` → margin `N.`; custom `label` → full-width heading. Setting `label` is the opt-in to full-width presentation.
- `\emDisplayNumber` expands to the frozen `number` value for use inside `label` (empty when `number` was not set). Prefer it over repeating `\inteval{...}` in the heading. `\thequestion` in the stem or in a document-level `\qformat` may still show the internal counter.
- An active document `\qformat` is saved and restored around an override; bare `number` still replaces it with margin `N.` for that question only. Unknown keys (for example `numbr=`) still error. Auto-generated `id` values still use the exam-class counter.

A bare `\question`, `\part`, `\subpart`, `\subsubpart`, `\choice` or `\CorrectChoice` still works for typesetting but is **not exported**. Use the `m` wrappers to export metadata. Question and part notes are only emitted when the corresponding item has marks. Unmarked parent notes are not exported in 0.2.x.

### Custom numbering example

When multiple-choice and numerical-response items are interleaved but students should see one continuing sequence, keep document-owned counters and pass the display number into the package (do not hard-code assessment offsets inside the package).

Plain full-width text heading:

```latex
\newcounter{nrq}
% ...
\mquestion[1]{
  id=nr01,
  type=nr,
  number=\inteval{29+\value{nrq}},
  label={Numerical Response \#\emDisplayNumber},
  notes={Horizontal translation}
}
```

### Diploma-style NR banner

For a coloured full-width banner, load a colour package in the document (for example `\usepackage{xcolor}` — not pulled in by `exammetadata`) and put the markup in `label`:

```latex
\usepackage{xcolor}
% ...
\mquestion[1]{
  id=nr01,
  type=nr,
  number=\inteval{29+\value{nrq}},
  label={%
    \colorbox{black}{%
      \textcolor{white}{%
        \sffamily\bfseries\small
        \,Numerical Response \#\emDisplayNumber\,%
      }%
    }%
  },
  notes={Horizontal translation}
}
```

Behaviour fixtures for these keys live under `fixtures/` (including `formatted-label-qformat.tex`).

## TSV fields

`assessment`, `version`, `question`, `id`, `kind`, `path`, `marks`, `outcomes`, `difficulty`, `type`, `notes`, `correct`.

`kind` is `question`, `part`, `subpart`, `subsubpart`, or `choice`. `path` identifies a nested item (`b.ii.a`), or the choice letter (`B`). The question number and ID identify the parent question. For mark aggregation, include only records with nonblank `marks` and ignore choice records.

## Caveats

- The package is a prototype and does not automatically detect unexported ordinary `exam` commands, enforce marks consistency, or validate curriculum outcome codes.
- Metadata should be plain text. Braces protect commas in `notes`; avoid literal tabs, newlines and LaTeX commands in metadata, since the exporter writes plain TSV without full quoting/escaping.
- Question IDs should be unique within an assessment/version.
- `\mchoice` and `\mcorrectchoice` emit records only when used; unwrapped choices are not recorded.
- Recompile after edits; don't rely on a partial TSV after a failed build.

## Commits and releases

This project uses [Conventional Commits](https://www.conventionalcommits.org/). Commit messages should follow:

```text
<type>[optional scope]: <description>
```

Common types: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`. There is no Node/commitlint hook in this repo; keep the format in review and in the agent skills.

Pushes to `main` run [release-please](https://github.com/googleapis/release-please). It opens a release pull request that updates `CHANGELOG.md`, `version.txt`, `.release-please-manifest.json`, and the version markers in `exammetadata.sty` and this README. Merging that pull request tags `vX.Y.Z` and publishes a GitHub Release.

- `feat` bumps the minor version (while below 1.0.0)
- `fix` bumps the patch version
- A `BREAKING CHANGE` footer bumps according to release-please's pre-major rules
- `chore`, `docs`, `refactor`, and `test` do not open a release on their own

See [ADR 0001](readme/adr/0001-release-please.md).
