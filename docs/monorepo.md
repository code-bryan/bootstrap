# Monorepo Workspace

This repository is the central workspace for building multiple projects with the SDD harness.

## Root Responsibilities

The root owns coordination, documentation, specs, agent configuration, and shared standards.

```text
.codex/     agent definitions and Codex configuration
.specs/     work registry, feature specs, and templates
docs/       harness docs, project kickoff docs, and shared standards
projects/   apps, services, packages, and experiments
```

## Project Layout

Each project should live under `projects/<project-slug>/`.

Recommended layout:

```text
projects/<project-slug>/
  src/
  tests/
  assets/
  docs/
  package.json
```

Use the target project's native structure when a framework requires a different layout.

## Work Registry

Every `.specs/tasks.json` item should identify the target project when the work belongs to a specific app or package.

```json
{
  "id": "001",
  "project": "example-app",
  "slug": "feature-slug",
  "workflow": "sdd"
}
```

Use `"project": "root"` for harness, documentation, repository tooling, or shared configuration work.

## Running Code

Run project commands from the target project directory unless root workspace tooling is added later. Document real commands in `docs/project-kickoff.md` and in the target project's own docs.
