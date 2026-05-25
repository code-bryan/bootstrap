# Requirements: FastAPI Example Items API

## Status

Approved

## Goal

Create the first monorepo project at `projects/api`: a minimal FastAPI API that returns a hard typed list of items and establishes the Python project structure for future API work.

## Scope

Included:

- FastAPI project under `projects/api`.
- Pip-based dependency files.
- SQLite selected as the initial persistence target, even if the first endpoint returns hard typed data.
- Screaming architecture organized by domain, with tests inside each domain.
- Pytest plus HTTPX-based API tests.
- Root `justfile` support for running API lint and tests through `just quickoff`.

Excluded:

- Authentication and authorization.
- Write endpoints.
- Database migrations.
- Docker and deployment setup.
- Production observability.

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
Statement: The API project shall live under `projects/api`.
Acceptance: The project files are created under `projects/api` and no application source is placed at the monorepo root.

### REQ-002

Type: Ubiquitous
Priority: Must
Statement: The API project shall expose a FastAPI application instance.
Acceptance: A test can import the application and send requests through an HTTPX-backed FastAPI test client.

### REQ-003

Type: Event-driven
Priority: Must
Statement: When a client requests the items endpoint, the API shall return a hard typed list of items.
Acceptance: A test request to `/items` receives HTTP 200 and a JSON array containing item objects shaped like `{ "id": 1, "name": "Example item" }`.

### REQ-004

Type: Ubiquitous
Priority: Must
Statement: The items domain shall own its route, schema, hard typed data provider, and tests.
Acceptance: The items implementation is grouped in an items domain directory with its tests colocated inside that domain.

### REQ-005

Type: Ubiquitous
Priority: Must
Statement: The API project shall use pip-compatible dependency management.
Acceptance: The project includes pip-installable dependency files for runtime and test dependencies.

### REQ-006

Type: Ubiquitous
Priority: Should
Statement: The API project shall declare SQLite as the initial persistence choice.
Acceptance: Project documentation or configuration records SQLite as the starting database decision without requiring a database-backed endpoint in this first increment.

### REQ-007

Type: Event-driven
Priority: Must
Statement: When `just quickoff` is run from the monorepo root, the harness shall run the configured API lint and test checks.
Acceptance: `just quickoff` completes successfully after the API project is implemented.

## Non-Functional Requirements

### NFR-001

Type: Ubiquitous
Priority: Must
Statement: The implementation shall follow the clean code standards in `docs/code-styles/clean-code.md`.
Acceptance: Reviewer confirms the implementation is simple, focused, readable, tested where appropriate, and avoids unrelated churn.

### NFR-002

Type: Ubiquitous
Priority: Must
Statement: The implementation shall follow the KISS principle in `docs/code-styles/kiss.md`.
Acceptance: Reviewer confirms the solution avoids unnecessary abstractions, dependencies, configuration, and future-only flexibility.

### NFR-003

Type: Ubiquitous
Priority: Must
Statement: The API project shall use pytest and HTTPX for endpoint testing.
Acceptance: Tests can be run from the monorepo root through `just quickoff` and from `projects/api` through the documented test command.

### NFR-004

Type: Ubiquitous
Priority: Must
Statement: The API project shall use Ruff for linting.
Acceptance: Ruff can be run from the monorepo root through `just quickoff` and from `projects/api` through the documented lint command.

## Edge Cases

- Empty item list behavior should remain valid JSON if the hard typed data is later empty.
- Tests should not require a running network server.
- The first implementation should not introduce database complexity before an endpoint needs persistence.
- The monorepo root should remain the main place to run checks.

## Open Questions

- [x] What exact item fields should be returned by the example endpoint? Use `id` and `name`.
- [x] Should the endpoint path be `/items` or `/api/items`? Use `/items`.
- [x] Should lint use `ruff`, or should the first increment only include tests? Use both Ruff and pytest.

## Human Approval

Approved: Yes
Approved by: Human
Date: 2026-05-25
