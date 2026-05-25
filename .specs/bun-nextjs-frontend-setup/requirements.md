# Requirements: Bun Next.js Frontend Workspace Setup

## Status

Approved

## Goal

Create the foundation for Bun-managed frontend apps in the monorepo and prepare the first Next.js app workspace.

## Scope

This work includes:

- Root Bun workspace configuration for frontend packages under `projects/*`.
- First frontend app under `projects/web` unless the human chooses another slug.
- Next.js app using Bun, TypeScript, App Router, and a `src/` directory.
- ESLint for linting.
- Tailwind CSS in the initial setup.
- Vitest for frontend tests.
- Root `justfile` commands for installing, running, linting, and checking frontend apps.

This work excludes UI feature implementation, authentication, API integration with `projects/api`, and deployment setup.

## Requirement Format

Requirements use EARS notation:

- Ubiquitous: The <system> shall <response>.
- Event-driven: When <trigger>, the <system> shall <response>.
- State-driven: While <state>, the <system> shall <response>.
- Optional: Where <feature is included>, the <system> shall <response>.
- Unwanted behavior: If <condition>, then the <system> shall <response>.
- Complex: When <trigger>, while <state>, the <system> shall <response>.

## Functional Requirements

### REQ-001

Type: Ubiquitous
Priority: Must
Statement: The monorepo shall define Bun workspace package discovery for frontend projects under `projects/*`.
Acceptance: The root package configuration lets Bun discover the first frontend app package without placing app source files at the monorepo root.

### REQ-002

Type: Ubiquitous
Priority: Must
Statement: The first Next.js frontend app shall live under `projects/web` unless the human approves a different project slug.
Acceptance: The app package, configuration, and source directory are located under the approved `projects/<project-slug>/` path.

### REQ-003

Type: Ubiquitous
Priority: Must
Statement: The frontend app shall use Next.js with TypeScript, App Router, and a `src/` directory.
Acceptance: The app configuration and file layout show TypeScript support, App Router routing, and application source files inside `src/`.

### REQ-004

Type: Event-driven
Priority: Must
Statement: When the human runs the root frontend install command, the harness shall install frontend dependencies with Bun.
Acceptance: A root `just` command invokes Bun dependency installation for the workspace.

### REQ-005

Type: Event-driven
Priority: Must
Statement: When the human runs the root frontend run command, the harness shall start the Next.js development server for the first frontend app.
Acceptance: A root `just` command starts the frontend app from the monorepo root with Bun.

### REQ-006

Type: Event-driven
Priority: Must
Statement: When the human runs the root frontend check command, the harness shall run the approved frontend quality checks.
Acceptance: A root `just` command runs ESLint, build/type checks, and Vitest from the monorepo root.

### REQ-007

Type: Event-driven
Priority: Must
Statement: When the human runs `just quickoff`, the harness shall include frontend checks once the frontend app exists.
Acceptance: The root `quickoff` command runs the frontend check command without removing the existing API checks.

### REQ-008

Type: Optional
Priority: Must
Statement: Where the human approves Tailwind CSS, the frontend app shall include Tailwind CSS in the initial Next.js setup.
Acceptance: The app includes the framework files and configuration needed for Tailwind styles to compile.

### REQ-009

Type: Optional
Priority: Must
Statement: Where the human approves a frontend test runner, the frontend workspace shall include Vitest in the initial setup.
Acceptance: A root `just` command can run Vitest tests from the monorepo root.

### REQ-010

Type: Ubiquitous
Priority: Must
Statement: The frontend app shall use ESLint for linting.
Acceptance: A root `just` command can run ESLint for the frontend app from the monorepo root.

## Non-Functional Requirements

### NFR-001

Type: Ubiquitous
Priority: Must
Statement: The implementation shall follow the clean code standards in `docs/code-styles/clean-code.md`.
Acceptance: Reviewer confirms the setup is simple, focused, readable, tested where appropriate, and avoids unrelated churn.

### NFR-002

Type: Ubiquitous
Priority: Must
Statement: The implementation shall follow the KISS principle in `docs/code-styles/kiss.md`.
Acceptance: Reviewer confirms the solution avoids unnecessary abstractions, dependencies, configuration, and future-only flexibility.

## Non-Goals

- Build user-facing UI features beyond the framework starter surface.
- Add authentication or authorization.
- Integrate the frontend app with `projects/api`.
- Add deployment, hosting, CI, or release automation.
- Create additional frontend apps beyond the first approved app workspace.

## Edge Cases

- If the approved frontend project slug is not `web`, the workspace and root commands must use the approved slug consistently.
- If `projects/web` or another approved target path already exists, the implementation must preserve unrelated files and avoid overwriting human edits.
- If a linter, Tailwind CSS, or test runner remains undecided at implementation time, the implementation must stop for human direction instead of guessing.
- If frontend checks are added to `just quickoff`, existing API checks must continue to run.

## Open Questions

- [x] Should the first frontend app use `projects/web` as the project slug? Yes.
- [x] Should the frontend app use ESLint, Biome, or another linting tool? Use ESLint.
- [x] Should the initial Next.js setup include Tailwind CSS? Yes.
- [x] Should the first increment include a frontend test runner, or only lint/build/type checks? Include Vitest.

## Human Approval

Approved: Yes
Approved by: Human
Date: 2026-05-25
