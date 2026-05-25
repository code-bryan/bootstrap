# Harness Bootstrap

Use this document to initialize the agent workflow for any project built in this monorepo.

## Read Order

1. `AGENTS.md`
2. `docs/harness/sdd-workflow.md`
3. `docs/harness/ears-requirements.md`
4. `docs/harness/agent-capabilities.md`
5. `docs/monorepo.md`
6. `docs/code-styles/clean-code.md`
7. `docs/code-styles/kiss.md`
8. `.specs/tasks.json`

## Bootstrap Checklist

- Confirm whether the request needs full SDD or the lightweight path.
- Identify the target project under `projects/<project-slug>/`, or use `root` for harness work.
- Check `.specs/tasks.json` for an existing item before creating a new one.
- For full SDD, create or update `requirements.md`, `design.md`, and `tasks.md`.
- Record human approvals before moving to the next phase.
- Run `just quickoff` when a `justfile` is present.
- Keep project-specific details out of `AGENTS.md`.

## Agent Coordination

The architect leads the session and decides when to use specialist agents. Scout gathers repository context for any agent that needs evidence. Planner drafts requirements and tasks. Coder implements only approved work. Reviewer validates the final change against the approved docs and code-style standards.

## Documentation Locations

- Harness workflow: `docs/harness/sdd-workflow.md`
- Requirement syntax: `docs/harness/ears-requirements.md`
- Agent capability limits: `docs/harness/agent-capabilities.md`
- Monorepo layout: `docs/monorepo.md`
- Code standards: `docs/code-styles/`
- Work registry: `.specs/tasks.json`
- Spec templates: `.specs/templates/`
- Project kickoff notes: `docs/project-kickoff.md`
