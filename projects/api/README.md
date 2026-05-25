# API

Minimal FastAPI project for the example items API.

## Setup

Create a virtual environment, then install runtime and development dependencies:

```sh
just install --dev
```

Use `just install` for runtime dependencies only.

## Commands

Run tests:

```sh
python -m pytest
```

Run lint:

```sh
python -m ruff check .
```

Run the API locally:

```sh
just run
```

Or from this directory:

```sh
.venv/bin/python -m uvicorn app.main:app --reload
```

## Persistence

SQLite is the initial persistence choice for this API. The current `/items`
endpoint returns hard typed example data, so no database code is included yet.
