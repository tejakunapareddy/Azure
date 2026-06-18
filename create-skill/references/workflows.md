# Workflow Patterns

## Sequential Workflows

For complex tasks, break operations into clear, sequential steps:

```markdown
## Workflow

1. Analyze the input (run analyze.py)
2. Create mapping (edit config.json)
3. Validate mapping (run validate.py)
4. Execute transformation (run transform.py)
5. Verify output (run verify.py)
```

## Conditional Workflows

For tasks with branching logic, guide through decision points:

```markdown
## Workflow

1. Determine the modification type:
   - **Creating new content?** → Follow "Creation workflow" below
   - **Editing existing content?** → Follow "Editing workflow" below

### Creation Workflow
1. Scaffold structure
2. Fill content
3. Validate

### Editing Workflow
1. Load existing
2. Apply changes
3. Validate
```

## Decision Trees

For complex routing, use decision trees:

```markdown
## Decision Tree

Is this a new file?
├── YES → Create from template
│   └── Which template type?
│       ├── Simple → Use minimal.md
│       └── Full → Use complete.md
└── NO → Modify existing
    └── What kind of change?
        ├── Add content → Append to section
        ├── Remove content → Delete section
        └── Restructure → Reorder sections
```
