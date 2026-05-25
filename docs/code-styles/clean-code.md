# Clean Code Standards

All app implementation should optimize for readability, maintainability, and small, reviewable changes.

## Core Principles

- Prefer simple, direct solutions over clever abstractions.
- Keep functions, components, and modules focused on one responsibility.
- Use descriptive names that explain intent, not mechanics.
- Make dependencies explicit through parameters, imports, or configuration.
- Avoid unrelated refactors while implementing a feature.
- Remove dead code instead of leaving commented-out alternatives.

## Structure

- Group code by feature or domain when possible.
- Keep shared utilities small and broadly useful before moving code into shared folders.
- Separate business logic from UI rendering and external integrations.
- Avoid files that mix validation, persistence, presentation, and orchestration without a clear boundary.

## Error Handling

- Handle expected failure states deliberately.
- Prefer clear validation paths over scattered defensive checks.
- Surface user-facing errors with useful, non-sensitive messages.
- Do not swallow errors silently unless the design explains why.

## Testing

- Add tests for new behavior, edge cases, and bug fixes.
- Keep tests readable and behavior-focused.
- Prefer stable assertions over implementation details.
- Use fixtures only when they reduce repetition without hiding intent.

## Review Checklist

- Does the code satisfy the linked requirements and tasks?
- Is the solution understandable without extra explanation?
- Are names, boundaries, and data flow clear?
- Are edge cases and error states handled?
- Are relevant tests or manual validation included?
- Is unrelated churn avoided?
