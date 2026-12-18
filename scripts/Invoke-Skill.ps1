<#
.SYNOPSIS
PowerShell runner for standalone skill repository res-premortem-inversion-thinking.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/res-premortem-inversion-thinking'
)

$ErrorActionPreference = 'Stop'
$SkillId = '454'
$SkillSlug = 'res-premortem-inversion-thinking'
$RepoUrl = 'https://github.com/vbc-official/res-premortem-inversion-thinking.git'

$RequiredInputs = @(
    @{ Field = 'Initiative Summary'; Detail = 'Scope, timeline, goals, and key milestones of the planned launch or project.' },
    @{ Field = 'Success Criteria'; Detail = 'Specific metrics that define success at 3, 6, and 12 months post-launch.' },
    @{ Field = 'Dependencies & Stakeholders'; Detail = 'Critical teams, vendors, systems, and external partners required for execution.' },
    @{ Field = 'Failure Horizon'; Detail = 'Future date (e.g., 6 or 12 months post-launch) used as the imaginary failure vantage point.' }
)
$Checklist = @(
    'Categorized failure narrative log spanning technical, market, financial, and org dimensions.',
    'Scored risk register with RPN rankings.',
    'Pre-launch prevention plan with owners and due dates.',
    'Post-launch early-warning triggers and rollback/kill-switch thresholds.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Running Pre-Mortem Analyses to Surface Failure Modes Before Launch'
            Category = 'Research, Learning & Critical Thinking'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
