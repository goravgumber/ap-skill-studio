# Architecture & Plugin Compatibility

## 1. Repository & Sync Architecture

AP Skill Studio separates **versioned skill authoring** from **local profile synchronization**:

- **Distribution Repository (`ap-skill-studio`):** Holds the curated `skills/`, custom `agents/`, `rules/AGENTS.md`, `plugin.json`, `catalog/`, PowerShell/Python management tools, and `notices/`.
- **Profile Targets (`~/.gemini/config/skills/`):** Synchronized idempotently into each isolated AP profile (`p1`–`p4`) and optionally the ordinary Windows user home (`%USERPROFILE%\.gemini\config\skills\`).
- **Why `~/.gemini/config/skills/`:**
  1. Shared global discovery root across Antigravity CLI, Antigravity App, and Antigravity IDE.
  2. Synced cleanly in both AP `isolated` and `unified` modes (`ProfileContext.swap_in_unified`).
  3. Isolated from profile auth tokens, Credential Manager slots, `GlobalAuthLock`, and `antigravity-cli/` session databases.

## 2. Standalone Agent Skills vs. Bundled Plugin Distribution

Running `agy plugin validate --strict .` against the repository passes with **0 errors and 0 warnings** across `plugin.json`, `3` custom subagents (`agents/`), `1` rules file (`rules/AGENTS.md`), and `57` skills (`skills/`). Every root `SKILL.md` is kept under `20,000` UTF-8 bytes, with detailed upstream procedures, laws, and catalogs placed in `references/` for on-demand loading via `read_file`.

### Practical Distinction
- **Standalone Agent Skills (`Sync-ApSkills.ps1` -> `~/.gemini/config/skills/`):** Recommended for isolated `p1`–`p4` AP profiles, preserving per-profile independence and non-destructive user-skill separation.
- **Bundled Plugin (`agy plugin install .`):** Passes strict validation (`0` errors, `0` warnings) for teams wanting `plugin.json` + `agents/` + `rules/AGENTS.md` + `skills/` installed as a single toggleable bundle.
- **GStack Skills (`office-hours`, `plan-*-review`, `review`, `qa`):** Upstream `garrytan/gstack` marks Antigravity CLI (`agy`) as an **experimental host**. AP Skill Studio strips Claude-specific `!` preamble hooks and telemetry while preserving checklists and specialists.
