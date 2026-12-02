<#
.SYNOPSIS
    Validates AP Skill Studio canonical library and synced profile skill directories (p1-p4 + optional user home).
#>

[CmdletBinding()]
param(
    [string[]]$Profiles,
    [switch]$IncludeUserHome,
    [switch]$CanonicalOnly,
    [string]$SourceSkillsDir,
    [string]$DataDirOverride
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot "ApSkillStudio.Common.ps1")

$repoSkills = Join-Path (Split-Path -Parent $PSScriptRoot) "skills"
$builtinNames = @()

if ($CanonicalOnly -and -not $DataDirOverride) {
    $effectiveSkills = if ($SourceSkillsDir) { $SourceSkillsDir } elseif (Test-Path $repoSkills) { $repoSkills } else { (Resolve-ApStudioContext).SkillsLibraryDir }
    $rootsToCheck = @(
        @{ label = "repository"; path = $effectiveSkills }
    )
} else {
    $ctx = Resolve-ApStudioContext -DataDirOverride $DataDirOverride
    $effectiveSkills = if ($SourceSkillsDir) { $SourceSkillsDir } elseif (Test-Path $repoSkills) { $repoSkills } else { $ctx.SkillsLibraryDir }
    $rootsToCheck = @(
        @{ label = "canonical"; path = $effectiveSkills }
    )

    if (-not $CanonicalOnly) {
        $targets = Get-ApSkillTargetDirs -Context $ctx -Profiles $Profiles -IncludeUserHome:$IncludeUserHome
        foreach ($t in $targets) {
            $rootsToCheck += @{ label = $t.TargetId; path = $t.SkillsDir }
        }
    }

    # Collect built-in skill names from first available profile for collision checking
    foreach ($p in $ctx.Profiles) {
        $bdir = Join-Path (Join-Path $ctx.ProfilesDir $p.name) "home\.gemini\antigravity-cli\builtin\skills"
        if (Test-Path $bdir) {
            $builtinNames = @(Get-ChildItem -Path $bdir -Directory | ForEach-Object { $_.Name })
            break
        }
    }
}

$inputObj = [ordered]@{
    roots         = $rootsToCheck
    builtin_names = $builtinNames
} | ConvertTo-Json -Depth 4

$validator = Join-Path $PSScriptRoot "validate_skills.py"
$tempInput = Join-Path ([System.IO.Path]::GetTempPath()) ("ap-skills-input-" + [guid]::NewGuid().ToString("N") + ".json")
try {
    [System.IO.File]::WriteAllText($tempInput, $inputObj, (New-Object System.Text.UTF8Encoding($false)))
    $prevErrorAction = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        $resultJson = & python $validator --input $tempInput
        $exitCode = $LASTEXITCODE
    }
    finally {
        $ErrorActionPreference = $prevErrorAction
    }
}
finally {
    Remove-Item -Path $tempInput -Force -ErrorAction SilentlyContinue
}

$rawResult = ($resultJson -join "`n").Trim()
if (-not $rawResult) {
    Write-Error "Skill validator produced no JSON output (exit code: $exitCode)."
    exit 1
}

try {
    $result = $rawResult | ConvertFrom-Json
}
catch {
    Write-Error "Failed to parse skill validator JSON output (exit code: $exitCode): $_`nRaw output:`n$rawResult"
    exit 1
}

Write-Host "=== AP Skill Studio Validation Summary ===" -ForegroundColor Cyan
@($result.roots) | Select-Object label, exists, skill_count, @{n="issues";e={@($_.issues).Count}}, @{n="warnings";e={@($_.warnings).Count}} | Format-Table -AutoSize

foreach ($r in @($result.roots)) {
    if (@($r.issues).Count -gt 0) {
        Write-Host "`n[$($r.label)] ISSUES:" -ForegroundColor Red
        @($r.issues) | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
    }
    if (@($r.warnings).Count -gt 0) {
        Write-Host "`n[$($r.label)] WARNINGS:" -ForegroundColor Yellow
        @($r.warnings) | ForEach-Object { Write-Host "  - $_" -ForegroundColor Yellow }
    }
}

Write-Host "`n=== Probe of Optional / External Dependencies ===" -ForegroundColor Cyan
$result.dependencies.PSObject.Properties | ForEach-Object {
    Write-Host ("  {0,-24} : {1}" -f $_.Name, $_.Value)
}

if ($exitCode -ne 0) {
    exit $exitCode
}
Write-Host "`nAll validated skill roots passed cleanly." -ForegroundColor Green
exit 0
