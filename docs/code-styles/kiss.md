# KISS Principle

KISS means "Keep It Simple and Stupid." In this repository, agents should choose the simplest solution that satisfies the approved requirements.

## Rules

- Prefer straightforward code over clever code.
- Do not introduce abstractions until repetition or complexity justifies them.
- Solve the current approved scope, not imagined future scope.
- Prefer existing project patterns over new frameworks, libraries, or architecture.
- Keep changes small enough for a human reviewer to understand quickly.
- Avoid configuration, indirection, or generic utilities unless they remove real complexity.

## Decision Check

Before implementing, ask:

- Is this needed for an approved requirement or task?
- Can this be done with fewer moving parts?
- Would a future maintainer understand this without extra explanation?
- Am I adding flexibility before there is evidence we need it?

## Review Checklist

- The solution directly satisfies the requirement.
- The design avoids unnecessary layers.
- The implementation avoids premature generalization.
- New dependencies are justified by clear value.
- The code is easy to delete or change later.
