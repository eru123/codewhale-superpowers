---
name: superpowers-execute
description: Use to implement an approved or obvious plan in CodeWhale with small patches, TDD, verification commands, rollback awareness, and truthful progress reports.
---

# CodeWhale Execute

## Purpose

Implement changes without turning the repository into a crime scene.

## Pre-flight

Before edits:

1. Read the plan or create a minimal one.
2. Check git status.
3. Identify current branch.
4. Run baseline tests when practical.
5. Record existing failures.
6. Avoid touching unrelated files.

## Patch cycle

For each task:

1. Load only relevant files.
2. Add or update tests first for behavior changes.
3. Run the targeted failing test if using TDD.
4. Apply the smallest patch.
5. Run targeted verification.
6. Inspect the diff.
7. Continue only when the batch is stable or the failure is understood.

## TDD fallback rules

If tests exist: use red-green-refactor.

If tests do not exist but can be added cheaply: add one focused test.

If no test harness exists: perform manual verification and report that automated regression coverage is missing.

## Subagent/delegate use

Use subagents when available for:

- Large codebase discovery.
- Independent review.
- Test failure investigation.
- API/schema impact checks.

Do not delegate final responsibility. Subagents are useful; they are not magical interns who absorb blame.

## Completion report

End with:

```markdown
## Summary

## Files changed

## Verification

## Known limitations

## Next safe action
```
