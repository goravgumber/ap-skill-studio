<#
.SYNOPSIS
    Cleanly removes ONLY AP Skill Studio-managed skills from target profiles (after backup),
    preserving all user-created skills and profile authentication untouched.
#>

[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string[]]$Profiles,
    [switch]$IncludeUserHome,
    [switch]$NoBackup,
    [string]$DataDirOverride
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot "ApSkillStudio.Common.ps1")

$ctx = Resolve-ApStudioContext -DataDirOverride $DataDirOverride
$targets = Get-ApSkillTargetDirs -Context $ctx -Profiles $Profiles -IncludeUserHome:$IncludeUserHome

$rows = @()
foreach ($t in $targets) {
    $managed = Read-ApStudioTargetState -StateFile $t.StateFile
    if ($managed.Count -eq 0) {
        $rows += [PSCustomObject]@{ Target = $t.TargetId; Removed = 0; Preserved = "all"; Status = "NO_MANAGED_STATE" }
        continue
    }

    if (-not $NoBackup -and -not $WhatIfPreference) {
        if ($t.Kind -eq "user-home") {
            & (Join-Path $PSScriptRoot "Backup-ApSkills.ps1") -Profiles @() -IncludeUserHome -DataDirOverride $DataDirOverride -Reason "pre-uninstall" | Out-Null
        } else {
            & (Join-Path $PSScriptRoot "Backup-ApSkills.ps1") -Profiles @($t.TargetId) -DataDirOverride $DataDirOverride -Reason "pre-uninstall" | Out-Null
        }
    }

    $removed = 0
    foreach ($skillName in @($managed.Keys)) {
        $skillPath = Join-Path $t.SkillsDir $skillName
        if (Test-Path $skillPath) {
            if ($PSCmdlet.ShouldProcess($skillPath, "Remove AP Skill Studio managed skill '$skillName'")) {
                Remove-Item -Path $skillPath -Recurse -Force
            }
            $removed++
        }
    }

    if ((Test-Path $t.StateFile) -and $PSCmdlet.ShouldProcess($t.StateFile, "Remove managed state file")) {
        Remove-Item -Path $t.StateFile -Force
    }

    $rows += [PSCustomObject]@{
        Target    = $t.TargetId
        Removed   = $removed
        Preserved = "unmanaged user skills & auth intact"
        Status    = if ($WhatIfPreference) { "WHATIF" } else { "UNINSTALLED" }
    }
}

$rows | Format-Table -AutoSize
