<#
.SYNOPSIS
    Creates timestamped zip backups of profile skill directories without touching auth files.
#>

[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string[]]$Profiles,
    [switch]$IncludeUserHome,
    [string]$DataDirOverride,
    [string]$Reason = "manual"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot "ApSkillStudio.Common.ps1")

$ctx = Resolve-ApStudioContext -DataDirOverride $DataDirOverride
$targets = Get-ApSkillTargetDirs -Context $ctx -Profiles $Profiles -IncludeUserHome:$IncludeUserHome

if (-not (Test-Path $ctx.BackupsDir)) {
    if ($PSCmdlet.ShouldProcess($ctx.BackupsDir, "Create backups directory")) {
        New-Item -ItemType Directory -Force -Path $ctx.BackupsDir | Out-Null
    }
}

$stamp = (Get-Date).ToString("yyyyMMdd-HHmmss")
$results = @()

foreach ($t in $targets) {
    $hasSkills = Test-Path $t.SkillsDir
    $hasState = Test-Path $t.StateFile
    if (-not $hasSkills -and -not $hasState) {
        $results += [PSCustomObject]@{ Target = $t.TargetId; Status = "SKIPPED_EMPTY"; Archive = $null }
        continue
    }

    $zipName = "$stamp-$($t.TargetId)-$Reason.zip"
    $zipPath = Join-Path $ctx.BackupsDir $zipName
    if ($PSCmdlet.ShouldProcess($t.SkillsDir, "Backup skills to $zipPath")) {
        $stageDir = Join-Path ([System.IO.Path]::GetTempPath()) ("ap-skill-bak-" + [guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Force -Path $stageDir | Out-Null
        try {
            if ($hasSkills) {
                Copy-Item -Path $t.SkillsDir -Destination (Join-Path $stageDir "skills") -Recurse -Force
            }
            if ($hasState) {
                Copy-Item -Path $t.StateFile -Destination (Join-Path $stageDir ".ap-skill-studio-state.json") -Force
            }
            Compress-Archive -Path (Join-Path $stageDir "*") -DestinationPath $zipPath -Force
            $results += [PSCustomObject]@{ Target = $t.TargetId; Status = "BACKED_UP"; Archive = $zipPath }
        }
        finally {
            Remove-Item -Path $stageDir -Recurse -Force -ErrorAction SilentlyContinue
        }
    } else {
        $results += [PSCustomObject]@{ Target = $t.TargetId; Status = "WHATIF"; Archive = $zipPath }
    }
}

$results | Format-Table -AutoSize
