# Notes: Global EditorConfig

## Status

Implemented for human review.

## Goal

Add repository-wide editor and formatter configuration so Neovim, agents, and command-line checks apply consistent whitespace, newline, indentation, and formatting defaults across all apps.

## Scope

- Add root `.editorconfig`.
- Add root Prettier configuration for JavaScript, TypeScript, JSON, CSS, Markdown, YAML, and other supported frontend/text files.
- Add root Ruff formatting defaults for Python projects.
- Add root ignore rules for generated app outputs, dependency directories, local environment files, and caches.
- Use common defaults for charset, line endings, final newline, trailing whitespace, and 2-space indentation.
- Preserve language-specific expectations with Python using 4 spaces and recipe files using tabs.
- Keep JavaScript, TypeScript, JSON, CSS, HTML, and YAML editor settings global at the repository root.
- Add root commands for format and format-check workflows.

## Validation

- Confirm `.editorconfig` exists at the repository root.
- Confirm Prettier and Ruff formatting configs exist at the repository root.
- Run existing checks after the change.
