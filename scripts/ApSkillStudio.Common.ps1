<#
.SYNOPSIS
    Shared path resolution, hashing, and AP integration helpers for AP Skill Studio.
#>

Set-StrictMode -Version Latest

function Resolve-ApStudioContext {
    <#
    .SYNOPSIS
        Resolves AP data_dir, profiles_dir, real user home, and skill-studio paths using AP's CLI.
    #>
    [CmdletBinding()]
    param(
        [string]$DataDirOverride
    )

    $realHome = [Environment]::GetFolderPath('UserProfile')
    if (-not $realHome) { $realHome = $env:USERPROFILE }

    $prevApDataDir = $env:AP_DATA_DIR
    try {
        if ($DataDirOverride) {
            $env:AP_DATA_DIR = $DataDirOverride
        }

        $whereJson = & ap --json where 2>$null
        $whereObj = $null
        if ($LASTEXITCODE -eq 0 -and $whereJson) {
            $whereObj = ($whereJson -join "`n") | ConvertFrom-Json
        }

        # When executed inside an isolated AP child shell, LOCALAPPDATA points to <profile>\home\AppData\Local
        # which has no profiles; fall back to real user LocalAppData\ap via AP_DATA_DIR if needed.
        $hasProfiles = $false
        if ($whereObj -and $whereObj.profiles_dir -and (Test-Path $whereObj.profiles_dir)) {
            $dirs = @(Get-ChildItem -Path $whereObj.profiles_dir -Directory -ErrorAction SilentlyContinue)
            if ($dirs.Count -gt 0) { $hasProfiles = $true }
        }

        if (-not $hasProfiles -and -not $DataDirOverride -and -not $prevApDataDir) {
            $candidateDataDir = Join-Path $realHome "AppData\Local\ap"
            if (Test-Path (Join-Path $candidateDataDir "profiles")) {
                $env:AP_DATA_DIR = $candidateDataDir
                $whereJson2 = & ap --json where 2>$null
                if ($LASTEXITCODE -eq 0 -and $whereJson2) {
                    $whereObj = ($whereJson2 -join "`n") | ConvertFrom-Json
                }
            }
        }

        if (-not $whereObj) {
            throw "Could not resolve AP paths via 'ap --json where'. Ensure 'ap' is installed and on PATH."
        }

        $dataDir = [string]$whereObj.data_dir
        $profilesDir = [string]$whereObj.profiles_dir
        $studioDir = Join-Path $dataDir "skill-studio"

        $listJson = & ap --json list 2>$null
        $profiles = @()
        if ($LASTEXITCODE -eq 0 -and $listJson) {
            $parsed = ($listJson -join "`n") | ConvertFrom-Json
            if ($parsed -is [System.Array]) {
                $profiles = @($parsed)
            } elseif ($parsed) {
                $profiles = @($parsed)
            }
        }

        return [PSCustomObject]@{
            DataDir          = $dataDir
            ProfilesDir      = $profilesDir
            StudioDir        = $studioDir
            SkillsLibraryDir = (Join-Path $studioDir "skills")
            ManifestFile     = (Join-Path $studioDir "manifest.json")
            BackupsDir       = (Join-Path $studioDir "backups")
            CacheReposDir    = (Join-Path $studioDir "cache\repos")
            RealUserHome     = $realHome
            AgyExecutable    = [string]$whereObj.agy_executable
            Profiles         = $profiles
        }
    }
    finally {
        [Environment]::SetEnvironmentVariable("AP_DATA_DIR", $prevApDataDir, "Process")
    }
}

function Get-ApSkillTargetDirs {
    <#
    .SYNOPSIS
        Returns target skill-root descriptors for requested AP profiles and optionally ordinary Windows user home.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)] $Context,
        [string[]]$Profiles,
        [switch]$IncludeUserHome
    )

    $availableNames = @($Context.Profiles | ForEach-Object { [string]$_.name })
    $selectedNames = if ($Profiles -and $Profiles.Count -gt 0) {
        $Profiles
    } else {
        $availableNames
    }

    $targets = New-Object System.Collections.Generic.List[object]
    foreach ($p in $selectedNames) {
        if ($availableNames -notcontains $p) {
            Write-Warning "Profile '$p' was not found in AP ($($Context.ProfilesDir))."
            continue
        }
        $homeDir = Join-Path (Join-Path $Context.ProfilesDir $p) "home"
        $configDir = Join-Path $homeDir ".gemini\config"
        $skillsDir = Join-Path $configDir "skills"
        $stateFile = Join-Path $configDir ".ap-skill-studio-state.json"
        $targets.Add([PSCustomObject]@{
            TargetId   = $p
            Kind       = "profile"
            HomeDir    = $homeDir
            ConfigDir  = $configDir
            SkillsDir  = $skillsDir
            StateFile  = $stateFile
        })
    }

    if ($IncludeUserHome) {
        $configDir = Join-Path $Context.RealUserHome ".gemini\config"
        $skillsDir = Join-Path $configDir "skills"
        $stateFile = Join-Path $configDir ".ap-skill-studio-state.json"
        $targets.Add([PSCustomObject]@{
            TargetId   = "windows-user"
            Kind       = "user-home"
            HomeDir    = $Context.RealUserHome
            ConfigDir  = $configDir
            SkillsDir  = $skillsDir
            StateFile  = $stateFile
        })
    }

    return $targets
}

function Get-DirectoryContentHash {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$Path
    )

    if (-not (Test-Path $Path)) { return $null }
    $base = (Resolve-Path $Path).Path.TrimEnd('\', '/')
    $files = @(Get-ChildItem -Path $base -Recurse -File -Force | Sort-Object FullName)
    $sb = New-Object System.Text.StringBuilder
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try {
        foreach ($f in $files) {
            $rel = $f.FullName.Substring($base.Length).TrimStart('\', '/').Replace('\', '/')
            $stream = [System.IO.File]::OpenRead($f.FullName)
            try {
                $fHashBytes = $sha.ComputeHash($stream)
            }
            finally {
                $stream.Dispose()
            }
            $fh = ([BitConverter]::ToString($fHashBytes)).Replace("-", "").ToLowerInvariant()
            $null = $sb.AppendLine("$rel`:$fh")
        }
        $bytes = [System.Text.Encoding]::UTF8.GetBytes($sb.ToString())
        $hashBytes = $sha.ComputeHash($bytes)
        return ([BitConverter]::ToString($hashBytes)).Replace("-", "").ToLowerInvariant()
    }
    finally {
        $sha.Dispose()
    }
}

function Read-ApStudioTargetState {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$StateFile)

    if (Test-Path $StateFile) {
        try {
            $raw = Get-Content -Path $StateFile -Raw -Encoding UTF8 | ConvertFrom-Json
            if ($raw -and $raw.managed_skills) {
                $map = @{}
                foreach ($prop in $raw.managed_skills.PSObject.Properties) {
                    $map[$prop.Name] = $prop.Value
                }
                return $map
            }
        }
        catch {
            Write-Warning "Failed to parse state file '$StateFile': $_"
        }
    }
    return @{}
}

function Write-ApStudioTargetState {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$StateFile,
        [Parameter(Mandatory)][hashtable]$ManagedSkills,
        [Parameter(Mandatory)][string]$TargetId
    )

    $dir = Split-Path -Parent $StateFile
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
    }
    $payload = [ordered]@{
        schema_version = "1.0.0"
        target_id      = $TargetId
        updated_at     = (Get-Date).ToUniversalTime().ToString("o")
        managed_skills = $ManagedSkills
    }
    $json = $payload | ConvertTo-Json -Depth 6
    [System.IO.File]::WriteAllText($StateFile, $json, (New-Object System.Text.UTF8Encoding($false)))
}
