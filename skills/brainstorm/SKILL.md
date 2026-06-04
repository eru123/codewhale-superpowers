---
name: superpowers-brainstorm
description: Use before implementation when requirements are vague, architectural choices exist, or the user has an idea that needs design refinement before CodeWhale edits files.
---

# CodeWhale Brainstorm

## Purpose

Turn rough intent into a useful design before code gets sprayed into the repo like confetti from a broken CI pipeline.

## When to use

Use this for new features, product behavior, architecture decisions, unclear refactors, public API design, database schema changes, UI/UX behavior, security-sensitive work, or any task where the wrong assumption would be expensive.

## Process

1. Restate the goal in plain user-visible terms.
2. Identify constraints, non-goals, existing project conventions, and likely integration points.
3. Ask only blocking questions. If a question is not blocking, make a reasonable assumption and mark it.
4. Inspect relevant files before making recommendations.
5. Present options when there are real alternatives.
6. Recommend a design and explain tradeoffs.
7. Save or present the final design before planning.

## Output format

Use this structure:

```markdown
## Goal

## Constraints and non-goals

## Evidence from the repository

## Options

### Option A
Pros:
Cons:

### Option B
Pros:
Cons:

## Recommendation

## Acceptance criteria
```

## Quality bar

A good brainstorm reduces ambiguity. It does not bury the user under imaginary enterprise diagrams unless the repo actually needs them.
