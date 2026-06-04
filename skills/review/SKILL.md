---
name: superpowers-review
description: Use before completion, after implementation, before merge/PR, or when the user asks CodeWhale to review code. Separates blocking issues, important risks, cleanup, and verification evidence.
---

# CodeWhale Review and Finish

## Purpose

Catch mistakes before the user does, which is traditionally considered better than public embarrassment.

## Review inputs

- User request.
- Plan or design, if any.
- Current git diff.
- Test results.
- Project conventions.

## Review checklist

Check for:

- Requirement mismatch.
- Incorrect edge cases.
- Security risks: secrets, auth, permissions, injection, unsafe deserialization.
- Data risks: migrations, destructive operations, race conditions, concurrency.
- Error handling and observability.
- Backward compatibility.
- Performance risks.
- Test coverage and verification gaps.
- Over-engineering and unrelated changes.

## Severity model

- Blocking: must fix before declaring done.
- Important: should fix or disclose before merge.
- Cleanup: nice to have; do not block unless user requested polish.

## Output format

```markdown
## Review result
Pass | Pass with notes | Blocked

## Blocking issues

## Important issues

## Cleanup suggestions

## Verification reviewed

## Finish recommendation
```

## Finish workflow

When implementation is complete:

1. Run final verification.
2. Summarize changed files.
3. Update handoff if useful.
4. Offer merge/PR/commit only if supported by the current workflow or requested by the user.
5. Do not claim a PR exists unless it was actually created.
