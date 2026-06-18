<#
.SYNOPSIS
    Creates a new skill from template

.EXAMPLE
    .\init_skill.ps1 my-new-skill -Path "$env:USERPROFILE\.copilot\skills"
    .\init_skill.ps1 api-helper -Path ".github\skills"
#>

param(
    [Parameter(Mandatory=$true, Position=0)]
    [string]$SkillName,
    
    [Parameter(Mandatory=$true)]
    [string]$Path
)

$ErrorActionPreference = "Stop"

$SkillTemplate = @"
---
name: $SkillName
description: [TODO: What it does. Use when [trigger phrases]. Handles [scenarios].]
---

# $($SkillName -replace '-', ' ' -replace '\b(\w)', { $_.Groups[1].Value.ToUpper() })

[TODO: Brief persona - "You are a [role] specializing in [domain]."]

## Workflow

[TODO: Step-by-step instructions with code examples]

1. First step
2. Second step
3. Decision point: If X, do Y; otherwise do Z

## Constraints

- [TODO: What NOT to do]
- [TODO: Boundaries and limitations]
"@

$SkillDir = Join-Path -Path $Path -ChildPath $SkillName

if (Test-Path $SkillDir) {
    Write-Error "Directory already exists: $SkillDir"
    exit 1
}

try {
    New-Item -ItemType Directory -Path $SkillDir -Force | Out-Null
    Write-Host "✅ Created: $SkillDir" -ForegroundColor Green
    
    $SkillMdPath = Join-Path -Path $SkillDir -ChildPath "SKILL.md"
    Set-Content -Path $SkillMdPath -Value $SkillTemplate -Encoding UTF8
    Write-Host "✅ Created: SKILL.md" -ForegroundColor Green
    
    Write-Host ""
    Write-Host "✅ Skill '$SkillName' initialized at $SkillDir" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:"
    Write-Host "1. Edit SKILL.md - complete the TODO items"
    Write-Host "2. Add scripts\, references\, assets\ as needed"
    Write-Host "3. Run quick_validate.ps1 to check structure"
}
catch {
    Write-Error "Failed to create skill: $_"
    exit 1
}
