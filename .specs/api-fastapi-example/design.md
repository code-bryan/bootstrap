# Design: FastAPI Example Items API

## Status

Approved

## Requirement Links

- REQ-001
- REQ-002
- REQ-003
- REQ-004
- REQ-005
- REQ-006
- REQ-007
- NFR-001
- NFR-002
- NFR-003
- NFR-004

## Architecture

Create a Python FastAPI project at `projects/api` using screaming architecture: the domain name should be visible at the top level of the application package.

Proposed layout:

```text
projects/api/
  README.md
  requirements.txt
  requirements-dev.txt
  app/
    __init__.py
    main.py
    items/
      __init__.py
      router.py
      schemas.py
      service.py
      test_items.py
```

`app/main.py` creates the FastAPI application and includes the items router. The items domain owns its route, response schema, hard typed data provider, and tests.

## Data Model

The first item shape is:

```json
{
  "id": 1,
  "name": "Example item"
}
```

Use a Pydantic model for the API response shape. Keep the data provider hard typed in the items domain for this increment. Document SQLite as the initial persistence choice in `projects/api/README.md`, but do not introduce database code until a persistence-backed requirement exists.

## API Flow

`GET /items` returns a JSON array of item objects.

The route should call a small domain service function, for example `list_items()`, rather than embedding hard typed data directly in the route handler. This keeps the route thin without adding unnecessary layers.

## Testing & Tooling

Use pytest plus FastAPI's HTTPX-backed test client. Place `test_items.py` inside `app/items/` to keep tests with the domain.

Use Ruff for linting. Root `just quickoff` should run the API lint and test commands after implementation.

## Clean Code Approach

Keep the implementation intentionally small:

- One FastAPI app factory or app instance in `app/main.py`.
- One router for the items domain.
- One schema model for item responses.
- One service function for hard typed items.
- No database code, dependency injection framework, repository abstraction, or configuration layer yet.

This follows `docs/code-styles/clean-code.md` and `docs/code-styles/kiss.md`.

## Risks & Tradeoffs

- Risk: Screaming architecture may feel heavy for one endpoint.
- Mitigation: Use only one domain folder and avoid extra abstractions.
- Risk: SQLite is selected but unused in the first endpoint.
- Mitigation: Document SQLite as the persistence direction without adding unused database code.

## Validation Strategy

- Unit/API test: `GET /items` returns HTTP 200.
- Unit/API test: response JSON matches the expected item list shape.
- Tooling: Ruff lint passes.
- Harness: `just quickoff` passes from the monorepo root.

## Human Approval

Approved: Yes
Approved by: Human
Date: 2026-05-25
