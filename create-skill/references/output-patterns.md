# Output Patterns

## Template Pattern

Provide templates for consistent output. Match strictness to needs.

**Strict (API responses, data formats):**

```markdown
## Output Format

ALWAYS use this exact structure:

# [Title]

## Summary
[One paragraph overview]

## Findings
- Finding 1
- Finding 2

## Recommendations
1. Action item
2. Action item
```

**Flexible (when adaptation is useful):**

```markdown
## Output Format

Sensible default, adapt as needed:

# [Title]

## Summary
[Overview]

## Details
[Adapt sections based on content]
```

## Examples Pattern

Show input/output pairs when output quality depends on seeing examples:

```markdown
## Commit Message Format

**Example 1:**
Input: Added user authentication with JWT tokens
Output:
```
feat(auth): implement JWT-based authentication

Add login endpoint and token validation middleware
```

**Example 2:**
Input: Fixed bug where dates displayed incorrectly
Output:
```
fix(reports): correct date formatting in timezone conversion

Use UTC timestamps consistently across report generation
```

Follow this style: type(scope): brief description, then details.
```

Examples communicate style better than descriptions alone.

## Checklist Pattern

For multi-step validation:

```markdown
## Before Completing

Verify:
- [ ] All tests pass
- [ ] No hardcoded values
- [ ] Error handling present
- [ ] Documentation updated
```
