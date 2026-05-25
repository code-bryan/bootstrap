# Tasks: FastAPI Example Items API

## Status

Approved

## Source Documents

- `.specs/api-fastapi-example/requirements.md`
- `.specs/api-fastapi-example/design.md`
- `.specs/api-fastapi-example/planner-review.md`

## Implementation Tasks

- [ ] TASK-001: Create the `projects/api` Python project structure. (Refs: REQ-001, REQ-004)
- [ ] TASK-002: Add pip-compatible runtime and development dependency files for FastAPI, pytest, HTTPX, and Ruff. (Refs: REQ-005, NFR-003, NFR-004)
- [ ] TASK-003: Create the FastAPI application entry point in `projects/api/app/main.py` and include the items router. (Refs: REQ-002, REQ-003)
- [ ] TASK-004: Create the items domain with route, schema, service, and hard typed data. (Refs: REQ-003, REQ-004)
- [ ] TASK-005: Document project setup, SQLite as the initial persistence choice, and local commands in `projects/api/README.md`. (Refs: REQ-005, REQ-006)
- [ ] TASK-006: Update the root `justfile` so `just quickoff` runs API Ruff lint and pytest checks. (Refs: REQ-007, NFR-003, NFR-004)
- [ ] TASK-007: Add minimal Python tooling configuration if needed for stable Ruff or pytest behavior. (Refs: NFR-003, NFR-004)

## Validation Tasks

- [ ] TEST-001: Add a pytest/HTTPX test proving `GET /items` returns HTTP 200. (Refs: REQ-002, REQ-003, NFR-003)
- [ ] TEST-002: Add a pytest/HTTPX test proving `GET /items` returns a JSON array matching `[{"id": 1, "name": "Example item"}]`. (Refs: REQ-003)
- [ ] TEST-003: Run Ruff against the API project. (Refs: NFR-004)
- [ ] TEST-004: Run pytest against the API project. (Refs: NFR-003)
- [ ] TEST-005: Run `just quickoff` from the monorepo root. (Refs: REQ-007)
- [ ] REVIEW-001: Confirm implementation follows `docs/code-styles/clean-code.md`. (Refs: NFR-001)
- [ ] REVIEW-002: Confirm implementation follows `docs/code-styles/kiss.md`. (Refs: NFR-002)

## Out Of Scope

- Authentication and authorization.
- Write endpoints.
- Database-backed item persistence.
- Database migrations.
- Docker and deployment setup.
- Production logging, metrics, or tracing.

## Human Approval

Approved: Yes
Approved by: Human
Date: 2026-05-25
