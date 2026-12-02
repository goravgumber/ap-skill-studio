<#
.SYNOPSIS
    Idempotently synchronizes AP Skill Studio's curated library into p1-p4 (and optional Windows user home).
    Never creates symlinks, never overwrites unmanaged user skills silently, and never touches auth files.
#>

[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string[]]$Profiles,
    [switch]$IncludeUserHome,
    [switch]$Force,
    [switch]$NoBackup,
    [string]$SourceSkillsDir,
    [string]$DataDirOverride
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot "ApSkillStudio.Common.ps1")

$ctx = Resolve-ApStudioContext -DataDirOverride $DataDirOverride
$repoSkills = Join-Path (Split-Path -Parent $PSScriptRoot) "skills"
$effectiveSourceSkills = if ($SourceSkillsDir) {
    $SourceSkillsDir
} elseif (Test-Path $repoSkills) {
    $repoSkills
} else {
    $ctx.SkillsLibraryDir
}

if (-not (Test-Path $effectiveSourceSkills)) {
    throw "Source skills library not found: $effectiveSourceSkills"
}

$targets = Get-ApSkillTargetDirs -Context $ctx -Profiles $Profiles -IncludeUserHome:$IncludeUserHome
if ($targets.Count -eq 0) {
    throw "No valid synchronization targets resolved."
}

$canonicalSkills = @(Get-ChildItem -Path $effectiveSourceSkills -Directory | Sort-Object Name)
$canonicalHashes = @{}
foreach ($cs in $canonicalSkills) {
    $canonicalHashes[$cs.Name] = Get-DirectoryContentHash -Path $cs.FullName
}

$summaryRows = @()
$hadErrors = $false

foreach ($t in $targets) {
    $added = 0; $updated = 0; $unchanged = 0; $skippedUser = 0; $removedManaged = 0; $errors = 0
    try {
        $existingState = Read-ApStudioTargetState -StateFile $t.StateFile
        $newState = @{}
        foreach ($k in $existingState.Keys) { $newState[$k] = $existingState[$k] }

        $needsBackup = $false
        if (-not $NoBackup -and (Test-Path $t.SkillsDir)) {
            foreach ($cs in $canonicalSkills) {
                $dstSkill = Join-Path $t.SkillsDir $cs.Name
                if (Test-Path $dstSkill) {
                    $dstHash = Get-DirectoryContentHash -Path $dstSkill
                    if ($dstHash -ne $canonicalHashes[$cs.Name] -and ($existingState.ContainsKey($cs.Name) -or $Force)) {
                        $needsBackup = $true
                        break
                    }
                }
            }
        }

        if ($needsBackup -and -not $WhatIfPreference) {
            if ($t.Kind -eq "user-home") {
                & (Join-Path $PSScriptRoot "Backup-ApSkills.ps1") -Profiles @() -IncludeUserHome -DataDirOverride $DataDirOverride -Reason "pre-sync" | Out-Null
            } else {
                & (Join-Path $PSScriptRoot "Backup-ApSkills.ps1") -Profiles @($t.TargetId) -DataDirOverride $DataDirOverride -Reason "pre-sync" | Out-Null
            }
        }

        if (-not (Test-Path $t.SkillsDir)) {
            if ($PSCmdlet.ShouldProcess($t.SkillsDir, "Create target skills directory")) {
                New-Item -ItemType Directory -Force -Path $t.SkillsDir | Out-Null
            }
        }

        foreach ($cs in $canonicalSkills) {
            $dstSkill = Join-Path $t.SkillsDir $cs.Name
            $srcHash = $canonicalHashes[$cs.Name]
            $isManaged = $existingState.ContainsKey($cs.Name)

            if (Test-Path $dstSkill) {
                # Guard against symlinks/junctions
                $item = Get-Item $dstSkill -Force
                if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
                    Write-Warning "[$($t.TargetId)] Skipping '$($cs.Name)': target is a reparse point/symlink."
                    $skippedUser++
                    continue
                }

                if (-not $isManaged -and -not $Force) {
                    Write-Warning "[$($t.TargetId)] Preserving existing unmanaged user skill '$($cs.Name)' (use -Force to overwrite)."
                    $skippedUser++
                    continue
                }

                $dstHash = Get-DirectoryContentHash -Path $dstSkill
                if ($dstHash -eq $srcHash -and $isManaged) {
                    $unchanged++
                    continue
                }

                if ($PSCmdlet.ShouldProcess($dstSkill, "Update managed skill '$($cs.Name)'")) {
                    Remove-Item -Path $dstSkill -Recurse -Force
                    Copy-Item -Path $cs.FullName -Destination $dstSkill -Recurse -Force
                    $newState[$cs.Name] = [ordered]@{
                        hash      = $srcHash
                        synced_at = (Get-Date).ToUniversalTime().ToString("o")
                    }
                }
                $updated++
            } else {
                if ($PSCmdlet.ShouldProcess($dstSkill, "Install skill '$($cs.Name)'")) {
                    Copy-Item -Path $cs.FullName -Destination $dstSkill -Recurse -Force
                    $newState[$cs.Name] = [ordered]@{
                        hash      = $srcHash
                        synced_at = (Get-Date).ToUniversalTime().ToString("o")
                    }
                }
                $added++
            }
        }

        # Prune skills previously managed by AP Skill Studio that are no longer in canonical library
        $canonicalNames = @($canonicalSkills | ForEach-Object { $_.Name })
        foreach ($oldName in @($existingState.Keys)) {
            if ($canonicalNames -notcontains $oldName) {
                $oldPath = Join-Path $t.SkillsDir $oldName
                if ($PSCmdlet.ShouldProcess($oldPath, "Remove retired managed skill '$oldName'")) {
                    if (Test-Path $oldPath) {
                        Remove-Item -Path $oldPath -Recurse -Force
                    }
                    $newState.Remove($oldName) | Out-Null
                }
                $removedManaged++
            }
        }

        if ($PSCmdlet.ShouldProcess($t.StateFile, "Write AP Skill Studio state")) {
            Write-ApStudioTargetState -StateFile $t.StateFile -ManagedSkills $newState -TargetId $t.TargetId
        }
    }
    catch {
        $errors++
        $hadErrors = $true
        Write-Error "[$($t.TargetId)] Synchronization failed: $_"
    }

    $summaryRows += [PSCustomObject]@{
        Target         = $t.TargetId
        Added          = $added
        Updated        = $updated
        Unchanged      = $unchanged
        PreservedUser  = $skippedUser
        RemovedManaged = $removedManaged
        Errors         = $errors
        SkillsPath     = $t.SkillsDir
    }
}

$summaryRows | Format-Table -AutoSize
if ($hadErrors) { exit 1 }
