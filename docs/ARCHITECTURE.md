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

Running `agy plugin validate .` against the repository reports:
- **0 errors** across `plugin.json`, `3` custom subagents (`agents/`), `1` rules file (`rules/AGENTS.md`), and `57` skills (`skills/`).
- **9 warnings** on large upstream `SKILL.md` files (`graphify`, `last30days`, and the 7 `gstack` skills) whose markdown bodies exceed Antigravity's `24,000`-byte inline plugin-skill loader cap (`agy plugin validate . --strict` fails on these warnings).

### Practical Distinction
- **Standalone Agent Skills (`Sync-ApSkills.ps1` -> `~/.gemini/config/skills/`):** Recommended default for all 57 skills. Avoids plugin loader truncation warnings, preserves per-profile independence across `p1`–`p4`, and reads local `sections/` and `references/` files smoothly.
- **Bundled Plugin (`agy plugin install .`):** Supported (`0` loader errors) for teams wanting `plugin.json` + `agents/` + `rules/AGENTS.md` + `skills/` as a single toggleable bundle, noting that the 9 large upstream skills load their first `24,000` bytes on activation and rely on progressive reads of `sections/` / `references/` for deeper steps.
- **GStack Skills (`office-hours`, `plan-*-review`, `review`, `qa`):** Upstream `garrytan/gstack` marks Antigravity CLI (`agy`) as an **experimental host**. AP Skill Studio strips Claude-specific `!` preamble hooks and telemetry while preserving checklists and specialists.
