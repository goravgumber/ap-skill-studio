# Windows 10/11 Setup & AP Profile Synchronization Guide

## Prerequisites

- **OS:** Windows 10 or Windows 11 (PowerShell 5.1+ built-in; PowerShell 7 optional)
- **Antigravity CLI:** `agy` installed and authenticated
- **AP (Antigravity Profiles):** `ap` CLI installed with isolated profiles (e.g., `p1`, `p2`, `p3`, `p4`)
- **Python 3.10+** (Python 3.12+ recommended for `/last30days`)
- **Git** (for `/using-git-worktrees` and `Update-ApSkills.ps1`)

No WSL, Bash, or symlink privileges (`Developer Mode`) are required—all synchronization uses standard directory copies and SHA-256 content hashes.

## Step 1: Dry-Run Synchronization (`-WhatIf`)

Preview every change across your AP profiles before touching any files:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Sync-ApSkills.ps1 -WhatIf
```

Include your ordinary Windows user home (`%USERPROFILE%\.gemini\config\skills`) as well:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Sync-ApSkills.ps1 -IncludeUserHome -WhatIf
```

## Step 2: Synchronize Profiles `p1`–`p4`

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Sync-ApSkills.ps1 -IncludeUserHome
```

What `Sync-ApSkills.ps1` guarantees:
- **AP Path Resolution:** Resolves AP's `profiles_dir` via `ap --json where` and `ap --json list` (automatically handling both ordinary Windows shells and isolated AP sub-shells).
- **Idempotent:** Computes SHA-256 hashes of every skill directory and skips unchanged skills.
- **Preserves User Skills:** Any pre-existing skill folder not tracked in `.ap-skill-studio-state.json` is skipped with a warning unless `-Force` is explicitly supplied.
- **Automatic Backups:** Saves a timestamped zip snapshot under `%LOCALAPPDATA%\ap\skill-studio\backups\` before modifying managed directories.

## Step 3: Validate Installation

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Test-ApSkills.ps1 -IncludeUserHome
```

Then inside your active Antigravity CLI TUI session, run:

```text
/skills reload
```

## Step 4: Backup, Restore & Uninstall

```powershell
# Create a manual backup for profile p1
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Backup-ApSkills.ps1 -Profiles p1

# Preview removing only Studio-managed skills (leaves user-created skills & auth intact)
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Uninstall-ApSkills.ps1 -IncludeUserHome -WhatIf

# Execute uninstall
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Uninstall-ApSkills.ps1 -IncludeUserHome

# Restore from a backup zip
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Restore-ApSkills.ps1 -ArchivePath "<path-to-zip>" -TargetProfile p1
```
