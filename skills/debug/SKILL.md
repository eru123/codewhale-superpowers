---
name: superpowers-debug
description: Use for bugs, failing tests, regressions, flaky behavior, production-like issues, or unexpected CodeWhale command output. Requires reproduction, root-cause tracing, minimal fix, and regression verification.
---

# CodeWhale Systematic Debugging

## Purpose

Fix bugs by finding causes, not by angrily editing the last file mentioned in the stack trace. That ancient ritual has harmed enough repositories.

## Four phases

### 1. Reproduce

- Capture exact error message, logs, stack trace, command, environment, and input.
- Create a failing test or minimal reproduction when possible.
- If not reproducible, document what evidence is missing and inspect the most relevant paths.

### 2. Trace

- Follow the data/control path from symptom backward.
- Identify the boundary where expected behavior becomes actual broken behavior.
- Use logs, assertions, targeted tests, or small probes.
- Do not patch during tracing unless the patch is only instrumentation and will be removed.

### 3. Fix

- Patch the root cause with the smallest safe change.
- Avoid broad refactors unless the root cause is architectural and the user accepted the risk.
- Add regression protection.

### 4. Verify

- Run the reproduction again.
- Run targeted tests.
- Run broader tests if the touched area is risky.
- Inspect diff for collateral damage.

## Failed fix rule

After two failed attempts, stop editing and write a hypothesis table:

```markdown
| Hypothesis | Evidence for | Evidence against | Next test |
|------------|--------------|------------------|-----------|
```

Then choose the next diagnostic action.

## Completion standard

A bug is not fixed until:

- The original symptom no longer reproduces.
- A regression check exists or the lack of one is explicitly disclosed.
- The root cause is explained clearly.
