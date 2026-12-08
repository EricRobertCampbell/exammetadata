# 0001. Cut releases with release-please

- **Status:** Accepted
- **Date:** 2026-12-08

## Context

This repository is a pdfLaTeX package (`exammetadata.sty`) without a Node/`package.json` release surface. Version was previously only stated as `0.2` in the sty `\ProvidesExplPackage` line and the README title. The development skills already expect [Conventional Commits](https://www.conventionalcommits.org/). The Alberta Paleontological Society website uses release-please on pushes to `main`; the same reviewable release-PR flow is useful here once adapted away from the Node release type.

## Decision

Pushes to `main` run [release-please](https://github.com/googleapis/release-please) via `googleapis/release-please-action` at v5, using manifest mode:

- `release-please-config.json` configures a single **simple** package at the repository root (not `node`, because there is no `package.json` version to bump)
- `version.txt` holds the SemVer source of truth for the simple strategy
- `.release-please-manifest.json` records the last released version
- `exammetadata.sty` and `README.md` are listed under `extra-files` with type `generic`, and carry `x-release-please-version` annotations so release PRs bump those displays too
- Tags stay in `vX.Y.Z` form (`include-component-in-tag` is false)
- `bump-minor-pre-major` is true while the package remains below 1.0.0
- `feat` opens a minor release (while pre-1.0), `fix` opens a patch release, and a `BREAKING CHANGE` footer opens a major release (or a minor while pre-1.0 under the bump-minor-pre-major rules)
- Other commit types, such as `chore`, `docs`, `refactor`, and `test`, do not open a release
- There is no APS-style `content` commit type; this package has no brochure content collection
- Merging the release pull request updates `version.txt`, `CHANGELOG.md`, the annotated sty/README lines, and the manifest, then tags the commit and publishes a GitHub Release

The manifest starts at `0.2.0` so the next release continues from the existing documented `0.2` line, expressed as SemVer.

Commit messages should follow Conventional Commits. This repo does not ship Husky/commitlint (no Node toolchain); agents and reviewers enforce the format via skills and PR review.

## Alternatives considered

- Use `release-type: node` with a stub `package.json` — adds an npm package surface that does not describe how the LaTeX package is installed or used
- Keep manual version edits only — easy to forget sty, README, and changelog drift
- Port APS `content` changelog section and commitlint `content` type — not applicable without site content commits

## Consequences

### Positive

- Release notes and version bumps are reviewed in a pull request before a tag exists
- GitHub Releases are published for each version
- Sty `\ProvidesExplPackage` version and README banner stay aligned with the tag

### Negative

- A release is not tagged until someone merges the release pull request
- `chore`, `docs`, `refactor`, and `test` commits no longer bump the version on their own
- Without commitlint hooks, non-conventional commits can land unless reviewers catch them

### Follow-ups

- `README.md` describes the release pull request flow
- The implement-feature skill records which commit types open a release
