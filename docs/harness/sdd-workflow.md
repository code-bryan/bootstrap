# Architect-Led SDD Workflow

This monorepo uses an architect-led workflow. The human communicates with the architect, and the architect coordinates scout, planner, coder, and reviewer agents.

## Work Paths

Use full SDD for meaningful features, architecture changes, risky behavior, and user-facing workflows. Use the lightweight path for small fixes, documentation updates, or chores.

## Full SDD Path

1. The architect identifies the target project and adds an item to `.specs/tasks.json` with `"workflow": "sdd"`.
2. The planner drafts `.specs/<slug>/requirements.md` using EARS notation.
3. The human approves requirements.
4. The architect drafts or coordinates `.specs/<slug>/design.md`.
5. The human approves design.
6. The planner drafts `.specs/<slug>/tasks.md`.
7. The human approves tasks.
8. The coder implements approved tasks only.
9. The reviewer validates implementation against requirements, design, tasks, `docs/code-styles/clean-code.md`, and `docs/code-styles/kiss.md`.
10. The human accepts or requests changes.

## Lightweight Path

Use `"workflow": "lightweight"` in `.specs/tasks.json`. Add a `notes.md` file when context is useful, then implement and review normally.

## tasks.json Item Shape

```json
{
  "id": "001",
  "project": "project-slug",
  "slug": "feature-slug",
  "title": "Feature Title",
  "type": "feature",
  "status": "draft",
  "workflow": "sdd",
  "phase": "requirements",
  "docs": {
    "requirements": ".specs/feature-slug/requirements.md",
    "design": ".specs/feature-slug/design.md",
    "tasks": ".specs/feature-slug/tasks.md"
  },
  "approvals": {
    "requirements": false,
    "design": false,
    "tasks": false,
    "implementation": false
  }
}
```

## Agent Roles

- `architect`: human-facing lead, workflow owner, design owner, and approval gatekeeper.
- `scout`: fast read-only exploration specialist for repository context.
- `planner`: requirements and task breakdown specialist.
- `coder`: implementation specialist for approved tasks.
- `reviewer`: validation specialist for acceptance criteria, tests, and risks.

## Clean Code Requirement

Every full SDD feature should include non-functional requirements that reference `docs/code-styles/clean-code.md` and `docs/code-styles/kiss.md`. Lightweight changes should still follow the same standards, even when they do not create full requirements, design, and tasks documents.

## Example Prompt

```text
Act as the architect. Start a full SDD workflow for <feature>. Use scout for repository context, coordinate planner, coder, and reviewer as needed, but wait for my approval before moving from requirements to design, from design to tasks, and from tasks to implementation.
```
