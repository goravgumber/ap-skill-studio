# Changelog

All notable changes to **AP Skill Studio** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.1] - 2026-12-02

### Fixed
- **Strict Antigravity Plugin Compatibility (`agy plugin validate --strict .`):** Refactored all 9 skills exceeding Antigravity's `24,000`-byte body limit (`plan-ceo-review`, `review`, `plan-design-review`, `graphify`, `plan-devex-review`, `office-hours`, `plan-eng-review`, `last30days`, `qa`) plus 3 skills between `20,000` and `24,000` bytes (`marketing-psychology`, `design-taste-frontend`, `seo-audit`) into concise root `SKILL.md` files (`< 20,000` UTF-8 bytes) with lossless `references/*.md` files and explicit routing tables.
- Fixed self-prefixed `./<skill-name>/...` relative paths inside GStack skills and `review` / `seo-audit` reference links.

## [1.0.0] - 2026-12-02

### Added
- **57 bundled Agent Skills** organized across 7 functional domains:
  - **12 Original Custom Skills:** `ap-skills`, `founder-review`, `idea-validation`, `customer-discovery`, `product-strategy`, `prd`, `pricing`, `gtm-launch`, `product-metrics`, `competitive-intelligence`, `investor-pitch`, `humanize`.
  - **15 Engineering Skills:** 8 curated skills from `obra/superpowers` and 7 experimental Antigravity-adapted skills from `garrytan/gstack`.
  - **4 Design Skills:** `ui-ux-pro-max` (with 20 GSAP presets), `impeccable`, `design-taste-frontend`, `redesign-existing-projects`.
  - **3 Research Skills:** `doc-coauthoring`, `graphify`, `last30days` (hardened for Windows 10).
  - **19 Marketing & Personal Brand Skills:** 10 from `coreyhaines31/marketingskills` (`pricing` prefixed to `mkt-pricing`) and 9 from `social-media-skills/skills`.
  - **4 Creative & Motion Skills:** `hyperframes`, `hyperframes-cli`, `motion-doctrine`, `cut-the-curve` from `heygen-com/hyperframes`.
- **Antigravity Plugin Packaging:** Official `plugin.json`, `assets/logo.svg`, `agents/` (`founder-strategist`, `engineering-reviewer`, `design-auditor`), and `rules/AGENTS.md`.
- **Windows 10 & AP Synchronization Suite:** PowerShell scripts (`Sync-ApSkills.ps1`, `Test-ApSkills.ps1`, `Update-ApSkills.ps1`, `Uninstall-ApSkills.ps1`, `Backup-ApSkills.ps1`, `Restore-ApSkills.ps1`) with `-WhatIf`, idempotent hashing, automatic backups, and non-destructive preservation of unmanaged user skills.
- **Validation & CI:** Zero-dependency `scripts/validate_skills.py`, pytest validation suite (`tests/test_studio_validation.py`), PowerShell sandbox tests (`tests/test_powershell_scripts.ps1`), and `.github/workflows/validate.yml`.
- **Licensing & Attribution:** Root `LICENSE`, `THIRD_PARTY_NOTICES.md`, per-skill `UPSTREAM_NOTICE.txt`, `notices/` directory, and explicit exclusion of non-OSI `remotion-dev/skills` and binary-heavy `agent-browser` in `catalog/EXTERNAL_SKILLS.md`.
