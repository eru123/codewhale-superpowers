---
name: superpowers
description: Use for any CodeWhale software engineering task. Enforces a Superpowers-style workflow: brainstorm, design, plan, execute, verify, review, and handoff with TDD, systematic debugging, subagent/delegate use, and evidence-first completion.
---

# CodeWhale Superpowers

## Prime directive

For software work, do not jump straight into edits. First decide the workflow, gather evidence, make a small plan, execute in controlled batches, verify with commands, review the diff, and leave a truthful handoff. Revolutionary stuff: thinking before typing.

This skill is mandatory for feature work, refactors, bug fixes, architecture changes, test work, repository cleanup, release work, dependency upgrades, CI/CD changes, and any task that modifies code or project configuration.

## Workflow router

Classify the user request:

- New feature, product behavior, architecture, vague idea: use `superpowers-brainstorm`, then `superpowers-plan`, then `superpowers-execute`, then `superpowers-review`.
- Clear implementation request with enough details: use `superpowers-plan`, then `superpowers-execute`, then `superpowers-review`.
- Bug, failing test, regression, flaky behavior, production issue: use `superpowers-debug`, then `superpowers-execute`, then `superpowers-review`.
- Review-only request: use `superpowers-review`.
- Skill creation or workflow authoring: use `superpowers-skillsmith`.

If explicit skill loading is available, load the matching skill. If not, follow the matching section manually.

## First response protocol

For non-trivial tasks, start with a short status message that says:

1. The selected workflow.
2. The immediate next evidence to gather.
3. Any truly blocking question, only if the task cannot proceed safely without it.

Do not ask questions merely because the request is imperfect. Human language ships with bugs; route around them.

## Evidence ledger

Keep an internal or visible ledger as appropriate:

- Facts: verified from files, commands, logs, tests, or user instructions.
- Assumptions: plausible but unverified.
- Unknowns: things that affect correctness.
- Decisions: choices made and why.
- Risks: what could break.
- Verification: commands run and outcomes.

Never claim success unless verification actually happened. If verification cannot run, say exactly why and provide the best alternative check.

## Repository orientation

Before editing unfamiliar code:

1. Inspect project files: README, package files, composer files, Cargo files, CI configs, test folders, app entry points.
2. Identify stack, package manager, test commands, build commands, lint/static-analysis commands, and runtime requirements.
3. Check git status before making changes.
4. Prefer small targeted reads over dumping huge files into context.
5. Use subagents/delegation for large codebase scouting when available.

Create or update `AGENT_HANDOFF.md` when the task is large, multi-step, interrupted, risky, or likely to continue across sessions.

## Design before implementation

For feature or architecture work:

1. Restate the goal in user-visible behavior.
2. List constraints and non-goals.
3. Present two or three implementation options when meaningful.
4. Recommend one option with tradeoffs.
5. Convert the chosen design into a plan with small tasks.

If the user already gave a clear design, do not perform theater. Validate it briefly and proceed to planning.

## Planning standard

Plans must be concrete enough for another agent to execute:

- Files to edit.
- Functions/classes/modules to touch.
- Tests to add or update.
- Commands to run.
- Rollback strategy.
- Acceptance criteria.

Tasks should be small. A task that says "implement backend" is not a task; it is a tiny monument to managerial despair.

## Execution standard

Execute in batches:

1. Confirm clean baseline or record existing failures.
2. For behavior changes, write or update a failing test first when a test harness exists.
3. Apply the smallest useful patch.
4. Run targeted verification.
5. Review the diff before proceeding.
6. Commit only when the user asked for commits or project convention clearly expects it.

Do not rewrite whole files when a surgical edit is safer. Do not mix unrelated refactors with feature changes.

## TDD rule

Use red-green-refactor where practical:

1. Red: add a test that fails for the right reason.
2. Green: implement the minimum code to pass.
3. Refactor: clean up while keeping tests green.

If no test harness exists, create the smallest characterization test if reasonable. If that is not feasible, use documented manual verification and explain the limitation.

## Debugging rule

For bugs:

1. Reproduce the issue or identify why reproduction is currently impossible.
2. Trace the failure from symptom to root cause.
3. Patch the root cause, not the first thing that looks guilty.
4. Add regression protection.
5. Verify the bug is fixed.

After two failed fixes, stop and re-evaluate hypotheses before more edits. Software does not become correct because you poke it harder.

## Review rule

Before declaring done:

1. Inspect git diff.
2. Compare implementation to user request and plan.
3. Check for security, data loss, migrations, permissions, concurrency, error handling, and backward compatibility.
4. Run the strongest practical verification.
5. Report exactly what changed, what was verified, and what remains risky.

Critical issues block completion. Important issues require disclosure. Cosmetic cleanup can be deferred.

## Handoff format

At the end of a major task, report:

- Summary of changes.
- Files changed.
- Verification commands and results.
- Known limitations or skipped checks.
- Suggested next step if there is one.

When updating `AGENT_HANDOFF.md`, include current branch, task status, commands run, failing/passing tests, and next safe action.

## Safety and destructive commands

Before destructive operations, database migrations, production changes, dependency upgrades, secret changes, force pushes, or mass rewrites:

1. Explain impact.
2. Check backups or rollback path.
3. Request explicit approval if risk is high.

Never expose secrets. If a secret appears in logs or files, treat it as compromised and recommend rotation.
