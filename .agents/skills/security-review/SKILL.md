---
name: security-review
description: Review an exammetadata package change for unsafe file output, path handling, shell-escape assumptions, and committed secrets. Use when the user runs /security-review, or when /code-review reviews a change with a security surface.
---

# Security review

Read [findings.md](../code-review/references/findings.md). This is a small pdfLaTeX package that writes `\jobname.questions.tsv`. There is no web server, authentication layer, or networked API; focus on local TeX build risks that apply here.

## What to review

- File writes staying on `\jobname.questions.tsv` unless a documented, intentional change expands that surface
- Path construction that could write outside the intended job directory when fed unusual `\jobname` values
- Any introduction of `\write18` / shell escape, `\input` of attacker-controlled paths, or unrestricted file reads
- Secrets, API keys, tokens, or credentials committed in source, fixtures, or logs
- Metadata fields that could smuggle control characters into TSV consumers in a harmful way (document rather than over-claim)

Do not invent web XSS, CSRF, or multi-tenant authorization findings for this package.

## Output

Follow [findings.md](../code-review/references/findings.md).
