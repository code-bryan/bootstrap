# Tasks: Bun Next.js Frontend Workspace Setup

## Status

Draft

## Source Documents

- requirements.md
- design.md

## Implementation Tasks

- [ ] TASK-001: Add root Bun workspace package configuration for frontend packages under `projects/*` without placing app source at the monorepo root. (Refs: REQ-001)
- [ ] TASK-002: Create the first frontend app workspace under `projects/web` using the framework-native Next.js structure. (Refs: REQ-002, REQ-003)
- [ ] TASK-003: Configure the web app for Next.js with TypeScript, App Router, and application files under `src/`. (Refs: REQ-003)
- [ ] TASK-004: Add Tailwind CSS setup for the web app and wire global styles through the App Router layout. (Refs: REQ-008)
- [ ] TASK-005: Add ESLint configuration and package scripts for frontend linting. (Refs: REQ-010)
- [ ] TASK-006: Add Vitest configuration and a minimal smoke test that avoids future-only UI behavior. (Refs: REQ-009, NFR-001, NFR-002)
- [ ] TASK-007: Add or update root `justfile` recipes for frontend install, run, lint, test, build, and check workflows using Bun. (Refs: REQ-004, REQ-005, REQ-006)
- [ ] TASK-008: Update `just quickoff` so it keeps the existing API checks and adds the frontend check workflow once the web app exists. (Refs: REQ-007)
- [ ] TASK-009: Keep setup focused on the approved project kickoff scope, avoiding API integration, authentication, deployment, shared frontend packages, and design-system abstractions. (Refs: NFR-001, NFR-002)

## Validation Tasks

- [ ] TEST-001: Run the root frontend install command and confirm Bun installs workspace dependencies successfully. (Refs: REQ-004)
- [ ] TEST-002: Run the root frontend lint command and confirm ESLint passes for `projects/web`. (Refs: REQ-010)
- [ ] TEST-003: Run the root frontend build command and confirm the Next.js app builds from `projects/web`. (Refs: REQ-003, REQ-006)
- [ ] TEST-004: Run the root frontend test command and confirm Vitest passes. (Refs: REQ-009)
- [ ] TEST-005: Run `just quickoff` from the monorepo root and confirm both existing API checks and new frontend checks pass. (Refs: REQ-006, REQ-007)
- [ ] REVIEW-001: Confirm the implementation follows `docs/code-styles/clean-code.md`. (Refs: NFR-001)
- [ ] REVIEW-002: Confirm the implementation follows `docs/code-styles/kiss.md`. (Refs: NFR-002)
- [ ] REVIEW-003: Confirm no excluded UI features, auth, API integration, deployment setup, or extra frontend apps were added. (Refs: NFR-001, NFR-002)

## Out Of Scope

- User-facing UI features beyond a starter surface needed by Next.js.
- Authentication or authorization.
- API integration with `projects/api`.
- Deployment, hosting, CI, or release automation.
- Additional frontend apps beyond `projects/web`.
- Shared frontend packages, custom design systems, state libraries, or API client abstractions.

## Human Approval

Approved: Yes
Approved by: Human
Date: 2026-05-25
