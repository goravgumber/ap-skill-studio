<#
.SYNOPSIS
    Restores a target profile's skills directory from an AP Skill Studio backup archive.
#>

[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Mandatory)][string]$ArchivePath,
    [Parameter(Mandatory)][string]$TargetProfile,
    [switch]$RestoreToUserHome,
    [string]$DataDirOverride
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot "ApSkillStudio.Common.ps1")

if (-not (Test-Path $ArchivePath)) {
    throw "Backup archive not found: $ArchivePath"
}

$ctx = Resolve-ApStudioContext -DataDirOverride $DataDirOverride
$targets = if ($RestoreToUserHome) {
    Get-ApSkillTargetDirs -Context $ctx -Profiles @() -IncludeUserHome
} else {
    Get-ApSkillTargetDirs -Context $ctx -Profiles @($TargetProfile)
}

if ($targets.Count -eq 0) {
    throw "Target '$TargetProfile' could not be resolved."
}
$target = $targets[0]

if ($PSCmdlet.ShouldProcess($target.SkillsDir, "Restore skills from $ArchivePath")) {
    # Safety backup before restore
    if ((Test-Path $target.SkillsDir) -or (Test-Path $target.StateFile)) {
        if ($RestoreToUserHome) {
            & (Join-Path $PSScriptRoot "Backup-ApSkills.ps1") -Profiles @() -IncludeUserHome -DataDirOverride $DataDirOverride -Reason "pre-restore" | Out-Null
        } else {
            & (Join-Path $PSScriptRoot "Backup-ApSkills.ps1") -Profiles @($TargetProfile) -DataDirOverride $DataDirOverride -Reason "pre-restore" | Out-Null
        }
    }

    $stageDir = Join-Path ([System.IO.Path]::GetTempPath()) ("ap-skill-restore-" + [guid]::NewGuid().ToString("N"))
    New-Item -ItemType Directory -Force -Path $stageDir | Out-Null
    try {
        Expand-Archive -Path $ArchivePath -DestinationPath $stageDir -Force
        if (-not (Test-Path $target.ConfigDir)) {
            New-Item -ItemType Directory -Force -Path $target.ConfigDir | Out-Null
        }
        $srcSkills = Join-Path $stageDir "skills"
        if (Test-Path $srcSkills) {
            if (Test-Path $target.SkillsDir) {
                Remove-Item -Path $target.SkillsDir -Recurse -Force
            }
            Copy-Item -Path $srcSkills -Destination $target.SkillsDir -Recurse -Force
        }
        $srcState = Join-Path $stageDir ".ap-skill-studio-state.json"
        if (Test-Path $srcState) {
            Copy-Item -Path $srcState -Destination $target.StateFile -Force
        }
        Write-Host "Restored skills for '$($target.TargetId)' from '$ArchivePath'."
    }
    finally {
        Remove-Item -Path $stageDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
