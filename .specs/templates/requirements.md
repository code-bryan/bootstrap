# Requirements: <Feature Name>

## Status

Draft

## Goal

Describe the user-visible outcome in one or two sentences.

## Scope

Describe what is included in this work.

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

Type: Event-driven
Priority: Must
Statement: When <trigger>, the <system> shall <response>.
Acceptance: <How a human or test verifies this requirement.>

## Non-Functional Requirements

### NFR-001

Type: Ubiquitous
Priority: Must
Statement: The implementation shall follow the clean code standards in docs/code-styles/clean-code.md.
Acceptance: Reviewer confirms the implementation is simple, focused, readable, tested where appropriate, and avoids unrelated churn.

### NFR-002

Type: Ubiquitous
Priority: Must
Statement: The implementation shall follow the KISS principle in docs/code-styles/kiss.md.
Acceptance: Reviewer confirms the solution avoids unnecessary abstractions, dependencies, configuration, and future-only flexibility.

## Non-Goals

- List behavior that is intentionally excluded.

## Edge Cases

- List empty, invalid, duplicate, slow, unavailable, or error states.

## Open Questions

- [ ] List decisions needed before design or implementation.

## Human Approval

Approved: No
Approved by:
Date:
