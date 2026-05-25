# EARS Requirements Guide

EARS keeps requirements consistent and testable.

## Patterns

- Ubiquitous: The <system> shall <response>.
- Event-driven: When <trigger>, the <system> shall <response>.
- State-driven: While <state>, the <system> shall <response>.
- Optional: Where <feature is included>, the <system> shall <response>.
- Unwanted behavior: If <condition>, then the <system> shall <response>.
- Complex: When <trigger>, while <state>, the <system> shall <response>.

## Example

```md
### REQ-001

Type: Event-driven
Priority: Must
Statement: When the user submits valid item details, the system shall save the item.
Acceptance: The saved item appears in the relevant list without refreshing the page.
```

## Guidance

Each requirement should have one behavior, a stable ID, a priority, and a clear acceptance check. If a requirement cannot be verified by a human or test, rewrite it before implementation.
