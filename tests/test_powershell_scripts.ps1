<#
.SYNOPSIS
    End-to-end sandbox test for AP Skill Studio PowerShell management scripts (Sync, Test, Backup, Uninstall).
    Runs in an isolated temporary AP_DATA_DIR without touching real user profiles.
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$scriptsDir = Join-Path $repoRoot "scripts"
$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("ap-studio-test-" + [guid]::NewGuid().ToString("N"))

try {
    # Create mock AP data layout with p1, p2 and an unmanaged user skill
    $p1Skills = Join-Path $tempRoot "profiles\p1\home\.gemini\config\skills"
    $p2Skills = Join-Path $tempRoot "profiles\p2\home\.gemini\config\skills"
    $p1Auth = Join-Path $tempRoot "profiles\p1\home\.gemini\antigravity-cli\settings.json"
    New-Item -ItemType Directory -Force -Path (Join-Path $p1Skills "my-custom-user-skill") | Out-Null
    New-Item -ItemType Directory -Force -Path $p2Skills | Out-Null
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $p1Auth) | Out-Null
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($p1Auth, '{"theme":"dark"}', $utf8NoBom)
    $userSkillText = "---`nname: my-custom-user-skill`ndescription: Existing user skill that must never be overwritten.`n---`n# User Skill`n"
    [System.IO.File]::WriteAllText((Join-Path $p1Skills "my-custom-user-skill\SKILL.md"), $userSkillText, $utf8NoBom)
    '{"name":"p1"}' | Set-Content -Path (Join-Path $tempRoot "profiles\p1\profile.json") -Encoding UTF8
    '{"name":"p2"}' | Set-Content -Path (Join-Path $tempRoot "profiles\p2\profile.json") -Encoding UTF8

    # Provide a tiny mock 'ap' shim in PATH so Resolve-ApStudioContext works in CI without real AP installed
    $shimDir = Join-Path $tempRoot "bin"
    New-Item -ItemType Directory -Force -Path $shimDir | Out-Null
    $apShim = @"
@echo off
if "%1"=="--json" if "%2"=="where" (
  echo {"data_dir":"$($tempRoot.Replace('\','\\'))","profiles_dir":"$((Join-Path $tempRoot 'profiles').Replace('\','\\'))","agy_executable":"agy.exe"}
  exit /b 0
)
if "%1"=="--json" if "%2"=="list" (
  echo [{"name":"p1"},{"name":"p2"}]
  exit /b 0
)
exit /b 1
"@
    [System.IO.File]::WriteAllText((Join-Path $shimDir "ap.cmd"), $apShim, [System.Text.Encoding]::ASCII)

    $origPath = $env:PATH
    $env:PATH = "$shimDir;$origPath"

    Write-Host "1. Testing Sync-ApSkills.ps1 -WhatIf..."
    & (Join-Path $scriptsDir "Sync-ApSkills.ps1") -DataDirOverride $tempRoot -WhatIf | Out-Null
    if (Test-Path (Join-Path $p1Skills "founder-review")) {
        throw "WhatIf modified target directory!"
    }

    Write-Host "2. Testing initial Sync-ApSkills.ps1..."
    & (Join-Path $scriptsDir "Sync-ApSkills.ps1") -DataDirOverride $tempRoot | Out-Null
    if (-not (Test-Path (Join-Path $p1Skills "founder-review\SKILL.md"))) {
        throw "Expected skill founder-review was not synced to p1."
    }
    if (-not (Test-Path (Join-Path $p1Skills "my-custom-user-skill\SKILL.md"))) {
        throw "User skill was deleted during sync!"
    }

    Write-Host "3. Testing idempotent second Sync-ApSkills.ps1..."
    & (Join-Path $scriptsDir "Sync-ApSkills.ps1") -DataDirOverride $tempRoot | Out-Null

    Write-Host "4. Testing Test-ApSkills.ps1..."
    & (Join-Path $scriptsDir "Test-ApSkills.ps1") -DataDirOverride $tempRoot | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "Test-ApSkills.ps1 failed on synced sandbox." }

    Write-Host "5. Testing Backup-ApSkills.ps1..."
    & (Join-Path $scriptsDir "Backup-ApSkills.ps1") -DataDirOverride $tempRoot -Profiles p1 -Reason "ci" | Out-Null
    $zips = @(Get-ChildItem (Join-Path $tempRoot "skill-studio\backups") -Filter "*.zip")
    if ($zips.Count -lt 1) { throw "No backup zip created." }

    Write-Host "6. Testing Uninstall-ApSkills.ps1..."
    & (Join-Path $scriptsDir "Uninstall-ApSkills.ps1") -DataDirOverride $tempRoot | Out-Null
    if (Test-Path (Join-Path $p1Skills "founder-review")) {
        throw "Managed skill founder-review was not uninstalled."
    }
    if (-not (Test-Path (Join-Path $p1Skills "my-custom-user-skill\SKILL.md"))) {
        throw "Unmanaged user skill was removed during uninstall!"
    }
    if ((Get-Content $p1Auth -Raw) -notmatch "dark") {
        throw "Auth/CLI settings file was altered!"
    }

    Write-Host "ALL POWERSHELL SANDBOX TESTS PASSED." -ForegroundColor Green
}
finally {
    if ($origPath) { $env:PATH = $origPath }
    Remove-Item -Path $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
}
