set shell := ["sh", "-cu"]

install mode="":
	python -m venv projects/api/.venv
	if [ "{{mode}}" = "--dev" ]; then \
		projects/api/.venv/bin/python -m pip install -r projects/api/requirements-dev.txt; \
	else \
		projects/api/.venv/bin/python -m pip install -r projects/api/requirements.txt; \
	fi

install-web:
	bun install

format:
	bun run format
	cd projects/api && .venv/bin/python -m ruff format .

format-check:
	bun run format:check
	cd projects/api && .venv/bin/python -m ruff format --check .

run-web:
	bun run --cwd projects/web dev

lint-web:
	bun run --cwd projects/web lint

test-web:
	bun run --cwd projects/web test

build-web:
	bun run --cwd projects/web build

check-web: lint-web build-web test-web

quickoff: lint test check-web

run:
	cd projects/api && .venv/bin/python -m uvicorn app.main:app --reload & \
	api_pid=$!; \
	bun run --cwd projects/web dev & \
	web_pid=$!; \
	trap 'kill "$api_pid" "$web_pid"' INT TERM EXIT; \
	wait

run-api:
	cd projects/api && .venv/bin/python -m uvicorn app.main:app --reload

lint:
	cd projects/api && .venv/bin/python -m ruff check .

test:
	cd projects/api && .venv/bin/python -m pytest
