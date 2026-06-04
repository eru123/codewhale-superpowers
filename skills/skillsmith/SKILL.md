---
name: superpowers-skillsmith
description: Use when creating, improving, testing, or installing CodeWhale skills. Produces SKILL.md directories with correct frontmatter, clear activation rules, examples, and validation steps.
---

# CodeWhale Skillsmith

## Purpose

Create CodeWhale skills that actually trigger and guide behavior, instead of becoming decorative markdown fossils.

## Skill structure

A CodeWhale skill is a directory containing `SKILL.md`:

```text
skills/my-skill/
└── SKILL.md
```

Required frontmatter:

```markdown
---
name: my-skill
description: Use when <specific trigger and outcome>.
---
```

## Writing rules

1. The description must include strong trigger phrases so CodeWhale can auto-select the skill.
2. Start with the purpose and when to use it.
3. Include a concrete process.
4. Include output formats.
5. Include stop conditions and verification rules.
6. Keep instructions actionable.
7. Avoid vague persona fluff.

## Test a skill

After writing a skill:

1. Install it into `.agents/skills` or `~/.codewhale/skills`.
2. Run `/skills` and confirm it appears.
3. Run `/skill <name>` and give it a sample task.
4. Verify the agent follows the process without being reminded.
5. Tighten the description if auto-selection is weak.

## Improvement checklist

- Does the skill say when it must be used?
- Does it define what done means?
- Does it prevent common failure modes?
- Does it require evidence rather than confidence?
- Does it include concise templates?
