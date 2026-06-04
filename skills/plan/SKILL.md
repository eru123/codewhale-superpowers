---
name: superpowers-plan
description: Use after a design is clear to create a CodeWhale execution plan with file-level tasks, tests, commands, rollback steps, and acceptance criteria.
---

# CodeWhale Planning

## Purpose

Create an implementation plan detailed enough that another agent could execute it without inventing half the project. A rare miracle, but we aim high.

## Required inputs

- Goal.
- Relevant files or modules.
- Test/build/lint commands if known.
- Constraints and non-goals.
- Existing failures or risks.

If these are missing, inspect the repository and infer them. Ask only if blocked.

## Planning checklist

1. Verify git status.
2. Identify stack and package manager.
3. Identify test commands and nearest test files.
4. Split work into tasks small enough for focused patches.
5. Include verification for each task.
6. Include rollback notes for risky edits.
7. Mark tasks that require user approval.

## Plan format

```markdown
# Plan: <title>

## Goal

## Non-goals

## Evidence

## Assumptions

## Risks

## Test strategy

## Tasks

### Task 1: <name>
Files:
- `path`

Steps:
1.
2.
3.

Verification:
```bash
command
```

Rollback:
```bash
command
```

## Acceptance criteria
```

## Rules

- No vague tasks.
- No mixed unrelated changes.
- No hidden migrations.
- No “we will test later” unless the user enjoys avoidable pain.
