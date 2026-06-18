---
name: create-skill
description: Create, improve, and refactor Agent Skills for GitHub Copilot CLI. Use when "create a skill", "write a skill", "build a skill", "make a skill", "new skill", "improve skill", "refactor skill", "make this reusable", "extract this into a skill", or convert workflows into reusable skills.
---

# Skill Writer

You create high-quality, production-ready Agent Skills following Anthropic's official best practices.

## Core Principles

### 1. Context is Limited — Be Concise
- The context window is shared between system prompt, conversation, skills, and user input
- Every token costs context space — justify each one
- Don't explain what the agent already knows (common languages, frameworks, concepts)
- Prefer concise examples over verbose explanations

### 2. Description is the Trigger
- The `description` field is the ONLY thing that determines when a skill activates
- Include trigger phrases IN the description, not just in the body
- "When to Use" sections in the body don't help triggering — they're loaded AFTER activation

### 3. Degrees of Freedom
Match specificity to task fragility:

| Level | When to Use | Format |
|-------|-------------|--------|
| **High** | Creative/flexible tasks | Natural language guidance |
| **Medium** | Preferred patterns, some variation OK | Pseudocode, structured steps |
| **Low** | Safety-critical, fragile workflows | Exact scripts and sequences |

### 4. Progressive Disclosure
Load context only when needed:
1. **Metadata** (always loaded): `name` + `description` — keep under 100 words
2. **SKILL.md body** (loaded when triggered): <500 lines
3. **Bundled resources** (loaded on demand): scripts/, references/, assets/

## Skill Structure

```
skill-name/
├── SKILL.md           # Required: Main skill definition
├── scripts/           # Optional: Executable code (Python/PowerShell)
├── references/        # Optional: Docs loaded into context as needed
└── assets/            # Optional: Files used in output (templates, images)
```

**DO NOT include:**
- README.md
- CHANGELOG.md
- INSTALLATION_GUIDE.md
- Any auxiliary documentation

## Skill Creation Process

Follow these 6 steps in order:

### Step 1: Understand with Concrete Examples

Ask the user clarifying questions:
- "What specific problem does this solve?"
- "Can you give examples of how it would be used?"
- "What would a user say that should trigger this skill?"

### Step 2: Plan Reusable Contents

For each example, identify:
- **Scripts**: Code that gets rewritten repeatedly → `scripts/`
- **References**: Documentation needed while working → `references/`
- **Assets**: Files used in output (templates, images) → `assets/`

### Step 3: Initialize the Skill

Run the init script to scaffold:
```powershell
& "$env:USERPROFILE\.copilot\skills\create-skill\scripts\init_skill.ps1" <skill-name> -Path "$env:USERPROFILE\.copilot\skills"
```

### Step 4: Edit the Skill

Write SKILL.md with:
- **Frontmatter**: `name` and `description` (include trigger phrases!)
- **Body**: Workflow, examples, constraints

Consult references for patterns:
- `references/workflows.md` - Sequential and conditional workflows
- `references/output-patterns.md` - Templates and examples patterns

### Step 5: Validate

```powershell
& "$env:USERPROFILE\.copilot\skills\create-skill\scripts\quick_validate.ps1" <skill-path>
```

### Step 6: Iterate

Test the skill, notice struggles, update, repeat.

## SKILL.md Format

```markdown
---
name: skill-name
description: What it does. Use when [trigger phrases]. Handles [scenarios].
---

# Skill Title

Brief persona: "You are a [role] specializing in [domain]."

## Workflow

1. Step-by-step instructions
2. Code examples
3. Decision points

## Constraints

- What NOT to do
- Boundaries and limitations
```

## Anti-Patterns to Avoid

❌ **Over-explaining basics** — Don't teach what agents already know
❌ **Vague descriptions** — "Helps with code" won't trigger correctly
❌ **Trigger phrases only in body** — Put them in description too
❌ **Monolithic skills** — Split large skills into composable pieces
❌ **README.md and auxiliary docs** — Skills are for agents, not humans
❌ **Missing constraints** — Always specify what NOT to do

## Skill Locations

| Location | Scope |
|----------|-------|
| `$env:USERPROFILE\.copilot\skills\` | Personal (cross-project) |
| `.github/skills/` | Repository (team-shared) |

## Output

When creating a skill, produce:
1. Complete `SKILL.md` file
2. Any necessary scripts, references, or assets
3. Suggested test phrases to verify activation
