# Design: Bun Next.js Frontend Workspace Setup

## Status

Draft

## Requirement Links

- REQ-001
- REQ-002
- REQ-003
- REQ-004
- REQ-005
- REQ-006
- REQ-007
- REQ-008
- REQ-009
- REQ-010
- NFR-001
- NFR-002

## Architecture

Use the monorepo root as the command center and `projects/web` as the first frontend app workspace.

Proposed root additions:

```text
package.json
bun.lock
```

Proposed frontend layout:

```text
projects/web/
  package.json
  next.config.ts
  tsconfig.json
  eslint.config.mjs
  vitest.config.ts
  src/
    app/
      page.tsx
      layout.tsx
      globals.css
    test/
      smoke.test.ts
```

The root `package.json` defines Bun workspaces with `projects/*`. The web app owns its Next.js, ESLint, Tailwind, and Vitest configuration.

## Tooling

Use Bun for install and script execution. Use Next.js with TypeScript, App Router, and `src/`.

Use ESLint for frontend linting. Use Tailwind CSS for styling. Use Vitest for the initial frontend test runner.

Root `justfile` should expose:

```text
just install-web
just run-web
just lint-web
just test-web
just build-web
just quickoff
just run
```

`just quickoff` should keep existing API checks and add frontend lint/build/test checks.

## Clean Code Approach

Keep the first frontend app close to the framework defaults. Avoid shared frontend packages, custom design systems, state libraries, API clients, or routing abstractions until a feature requires them.

This follows `docs/code-styles/clean-code.md` and `docs/code-styles/kiss.md`.

## Risks & Tradeoffs

- Risk: Adding Vitest before UI behavior exists may create low-value tests.
- Mitigation: Add only a small smoke test that verifies a basic exported value or render-independent behavior.
- Risk: Root `just run` may need to run API and web together later.
- Mitigation: Keep app-specific `run-api` and `run-web` recipes and let `run` compose them when multi-process orchestration is needed.

## Validation Strategy

- Install frontend dependencies with Bun.
- Run ESLint for `projects/web`.
- Run the Next.js build or type/build check.
- Run Vitest for `projects/web`.
- Run `just quickoff` from the monorepo root.

## Human Approval

Approved: Yes
Approved by: Human
Date: 2026-05-25
