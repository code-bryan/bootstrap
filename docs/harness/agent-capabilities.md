# Agent Capability Policy

Agents should use the smallest capability set needed to complete their role. Prefer read-only exploration before write access.

## Capability Matrix

| Agent | Sandbox | May Edit | May Run Commands | May Spawn/Coordinate |
| --- | --- | --- | --- | --- |
| `architect` | `workspace-write` | Harness docs, `.specs/`, root config | Read-only checks, `just quickoff` if configured | Yes |
| `scout` | `read-only` | Nothing | Read-only discovery commands | No |
| `planner` | `workspace-write` | `.specs/` planning docs and task registry | Read-only checks | No |
| `coder` | `workspace-write` | Approved target project source/tests and directly required config | Build, format, lint, test commands | No |
| `reviewer` | `read-only` | Nothing | Read-only inspection and validation commands | No |

## General Rules

- Do not use browser, web, image, MCP, or external-network tools unless the architect or human explicitly authorizes them for the task.
- Do not use broad filesystem writes when a narrow edit is enough.
- Do not run destructive commands.
- Do not install dependencies unless the approved task requires it and the human has approved network or package changes.
- Report missing capability instead of working around the restriction.

## Delegation Rule

Only the architect coordinates other agents. Specialist agents should complete their assigned role, write durable outputs when requested, and return concise file references.
