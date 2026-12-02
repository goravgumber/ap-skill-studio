<#
.SYNOPSIS
    Safely fetches upstream repository updates into AP Skill Studio's cache without executing third-party installers.
#>

[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string[]]$Repositories,
    [string]$DataDirOverride
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot "ApSkillStudio.Common.ps1")

$ctx = Resolve-ApStudioContext -DataDirOverride $DataDirOverride
if (-not (Test-Path $ctx.CacheReposDir)) {
    throw "Upstream repo cache not found: $($ctx.CacheReposDir)"
}

$repoDirs = @(Get-ChildItem -Path $ctx.CacheReposDir -Directory | Sort-Object Name)
if ($Repositories -and $Repositories.Count -gt 0) {
    $repoDirs = @($repoDirs | Where-Object { $Repositories -contains $_.Name })
}

$report = @()
foreach ($r in $repoDirs) {
    if (-not (Test-Path (Join-Path $r.FullName ".git"))) { continue }
    $beforeSha = (& git -C $r.FullName rev-parse HEAD 2>$null).Trim()
    $afterSha = $beforeSha
    $status = "UNCHANGED"

    if ($PSCmdlet.ShouldProcess($r.Name, "git fetch & fast-forward pull (hooks disabled)")) {
        try {
            & git -C $r.FullName -c core.hooksPath=NUL fetch --depth 1 origin HEAD 2>&1 | Out-Null
            $fetchedSha = (& git -C $r.FullName rev-parse FETCH_HEAD 2>$null).Trim()
            if ($fetchedSha -and $fetchedSha -ne $beforeSha) {
                $env:GIT_LFS_SKIP_SMUDGE = "1"
                & git -C $r.FullName -c core.hooksPath=NUL checkout -f FETCH_HEAD 2>&1 | Out-Null
                $afterSha = (& git -C $r.FullName rev-parse HEAD 2>$null).Trim()
                $status = "UPDATED_CACHE (review diff & re-run studio curation before Sync-ApSkills.ps1)"
            }
        }
        catch {
            $status = "ERROR: $_"
        }
    } else {
        $status = "WHATIF"
    }

    $report += [PSCustomObject]@{
        Repository = $r.Name
        BeforeSHA  = $beforeSha.Substring(0, [Math]::Min(10, $beforeSha.Length))
        AfterSHA   = $afterSha.Substring(0, [Math]::Min(10, $afterSha.Length))
        Status     = $status
    }
}

$report | Format-Table -AutoSize
Write-Host "Note: Update-ApSkills.ps1 never auto-executes upstream install scripts or overwrites profile skills directly." -ForegroundColor Yellow
