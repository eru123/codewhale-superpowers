# CodeWhale Superpowers

A CodeWhale-compatible skill pack that brings Superpowers-style agentic development to CodeWhale — structured workflows, TDD guardrails, systematic debugging, and evidence-driven completion.

This is not the upstream Superpowers plugin. It is a clean-room, CodeWhale-oriented workflow skill pack designed for CodeWhale's `SKILL.md` skill system.

Repo: [github.com/eru123/codewhale-superpowers](https://github.com/eru123/codewhale-superpowers)

## What it gives CodeWhale

- Structured feature workflow: brainstorm → design → plan → execute → verify → review → finish.
- TDD guardrails: red → green → refactor, with fallback rules for legacy projects that have no test harness.
- Systematic debugging: reproduce, trace root cause, fix minimally, prove regression protection.
- Evidence ledger: facts, assumptions, unknowns, decisions, risks, and verification commands.
- CodeWhale-specific habits: small patches, approval-friendly edits, subagent/delegate use, side-git awareness, and truthful handoff notes.
- A meta skill for creating future CodeWhale skills.

## Install

### Quick install (Linux / macOS / Windows Git Bash / WSL)

```bash
git clone --depth 1 https://github.com/eru123/codewhale-superpowers
cd codewhale-superpowers
./install.sh
```

This copies skills to `~/.codewhale/skills`.

### Install into one project only

```bash
./install.sh --workspace
```

This copies skills to `./.agents/skills` — better for repo-specific workflows.

### After install

Inside CodeWhale:

```text
/skills
/skill superpowers
```

## Suggested first prompt

```text
Use superpowers. Inspect this repository, identify the stack, test commands, build commands, and project risks. Create AGENT_HANDOFF.md with your findings. Do not edit app code yet.
```

## Skill list

| Skill | Purpose |
|-------|---------|
| `superpowers` | Router and master workflow |
| `superpowers-brainstorm` | Requirements, design alternatives, risk discovery |
| `superpowers-plan` | Implementation planning with file-level tasks |
| `superpowers-execute` | Small-batch implementation with TDD and verification |
| `superpowers-debug` | Root-cause debugging workflow |
| `superpowers-review` | Self-review, diff review, and finish workflow |
| `superpowers-skillsmith` | Author new CodeWhale skills |

## Usage patterns

Feature request:

```text
/skill superpowers
Build [feature]. Start with design, then plan, then execute only after the plan is clear.
```

Bug fix:

```text
/skill superpowers-debug
Investigate [bug]. Reproduce first, do not patch until you have a traced root cause.
```

Implementation from an existing plan:

```text
/skill superpowers-execute
Execute docs/plans/my-plan.md in small batches. Use TDD where possible and verify after each batch.
```

Code review:

```text
/skill superpowers-review
Review the current diff against the plan and project conventions. Separate blocking issues from nice-to-have cleanup.
```

## Notes

Skills cannot add true Claude/Codex plugin slash commands or lifecycle hooks by themselves. This pack imitates the behavior through CodeWhale's skill system. CodeWhale can auto-select skills when descriptions match, but explicit `/skill superpowers` is still the most reliable way to force the workflow.
