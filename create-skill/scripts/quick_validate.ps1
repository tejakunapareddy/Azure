<#
.SYNOPSIS
    Validates a skill directory structure

.EXAMPLE
    .\quick_validate.ps1 "$env:USERPROFILE\.copilot\skills\my-skill"
#>

param(
    [Parameter(Mandatory=$true, Position=0)]
    [string]$SkillPath
)

function Test-Skill {
    param([string]$Path)
    
    $SkillPath = Resolve-Path $Path -ErrorAction SilentlyContinue
    if (-not $SkillPath) {
        return @{ Valid = $false; Message = "Path not found: $Path" }
    }
    
    $SkillMd = Join-Path -Path $SkillPath -ChildPath "SKILL.md"
    if (-not (Test-Path $SkillMd)) {
        return @{ Valid = $false; Message = "SKILL.md not found" }
    }
    
    $Content = Get-Content -Path $SkillMd -Raw -Encoding UTF8
    
    # Check frontmatter exists
    if (-not $Content.StartsWith("---")) {
        return @{ Valid = $false; Message = "No YAML frontmatter found (must start with ---)" }
    }
    
    # Extract frontmatter ((?s) enables single-line mode for . to match newlines)
    if ($Content -match "(?s)^---\r?\n(.*?)\r?\n---" ) {
        $Frontmatter = $Matches[1]
    }
    else {
        return @{ Valid = $false; Message = "Invalid frontmatter format (missing closing ---)" }
    }
    
    # Check required fields
    if ($Frontmatter -notmatch "name:") {
        return @{ Valid = $false; Message = "Missing 'name' in frontmatter" }
    }
    if ($Frontmatter -notmatch "description:") {
        return @{ Valid = $false; Message = "Missing 'description' in frontmatter" }
    }
    
    # Extract and validate name
    if ($Frontmatter -match "name:\s*(.+)") {
        $Name = $Matches[1].Trim()
        if ($Name -notmatch "^[a-z0-9-]+$") {
            return @{ Valid = $false; Message = "Name '$Name' must be hyphen-case (lowercase, digits, hyphens only)" }
        }
        if ($Name -match "^-|--|-$") {
            return @{ Valid = $false; Message = "Name '$Name' has invalid hyphen placement" }
        }
        if ($Name.Length -gt 64) {
            return @{ Valid = $false; Message = "Name too long ($($Name.Length) chars, max 64)" }
        }
    }
    
    # Extract and validate description
    if ($Frontmatter -match "description:\s*(.+)") {
        $Description = $Matches[1].Trim()
        if ($Description -match "[<>]") {
            return @{ Valid = $false; Message = "Description cannot contain angle brackets" }
        }
        if ($Description.Length -gt 1024) {
            return @{ Valid = $false; Message = "Description too long ($($Description.Length) chars, max 1024)" }
        }
    }
    
    # Check for prohibited files
    $Prohibited = @("README.md", "CHANGELOG.md", "INSTALLATION_GUIDE.md")
    foreach ($File in $Prohibited) {
        if (Test-Path (Join-Path -Path $SkillPath -ChildPath $File)) {
            return @{ Valid = $false; Message = "Prohibited file found: $File (skills are for agents, not humans)" }
        }
    }
    
    return @{ Valid = $true; Message = "✅ Skill is valid!" }
}

$Result = Test-Skill -Path $SkillPath
Write-Host $Result.Message -ForegroundColor $(if ($Result.Valid) { "Green" } else { "Red" })
exit $(if ($Result.Valid) { 0 } else { 1 })
