# Contributing to AP Skill Studio

Contributions that improve custom skills, Windows compatibility, validation coverage, or documentation are welcome.

## Guidelines

1. **Follow the Official Antigravity Agent Skills Format:**
   - Place each skill in `skills/<skill-name>/SKILL.md` with lowercase kebab-case `name` matching the directory name and a clear third-person `description`.
   - Keep `SKILL.md` concise (ideally under 24,000 bytes so plugin loaders do not truncate it) and move bulky guides into `references/`.
2. **Respect Licensing & Attribution:**
   - Original contributions are licensed under MIT (`LICENSE`).
   - Do **not** add third-party skills without verifying an OSI-compatible redistribution license (e.g., MIT or Apache-2.0), preserving copyright notices in `notices/` and `THIRD_PARTY_NOTICES.md`, and recording the exact source commit SHA in `catalog/manifest.json`.
   - Do **not** bundle skills under source-available or commercial-restricted licenses (such as Remotion).
3. **Security & Windows 10 Hygiene:**
   - Never commit API keys, OAuth tokens, private profile directories, browser-cookie scrapers, or personal filesystem paths.
   - Ensure PowerShell management scripts support Windows PowerShell 5.1+ and `-WhatIf`, never create unrequested symlinks, and never overwrite unmanaged user skills silently.
4. **Validate Before Opening a PR:**
   - Run `python -m pytest`
   - Run `python scripts/validate_skills.py` (via `scripts/Test-ApSkills.ps1 -CanonicalOnly` on Windows)
   - If `agy` is installed, run `agy plugin validate .`
