<div align="center">

<img src="assets/logo.svg" alt="AP Skill Studio Logo" width="96" height="96" />

# AP Skill Studio

**Curated Google Antigravity CLI Agent Skills Ecosystem for Windows 10/11 & AP (Antigravity Profiles)**

[![Bundled Skills](https://img.shields.io/badge/Bundled%20Skills-57-0ea5e9)](#skill-categories)
[![Custom Skills](https://img.shields.io/badge/Custom%20Skills-12-22c55e)](#founder-and-product-toolkit)
[![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11%20%2B%20AP-1e293b)](#windows-specific-setup)
[![License](https://img.shields.io/badge/License-MIT%20%2B%20Apache--2.0%20Notices-6366f1)](#license-and-attribution)

</div>

---

## Project Overview

**AP Skill Studio** is a curated, security-audited, Windows-first Agent Skills library and synchronization suite built for **Google Antigravity CLI (`agy`)** and **[AP — Antigravity Profiles](https://github.com/goravgumber/ap)** (`p1`–`p4`).

Instead of blindly installing entire third-party repositories with broken Linux hooks, Claude-specific assumptions, or duplicate slash commands, AP Skill Studio provides:
- **12 original founder, product, and clarity skills** authored specifically for startup validation, strategy, PRDs, pricing, GTM, metrics, competitive intelligence, investor pitches, and natural editing.
- **45 vetted community skills** curated from 11 permissive (MIT / Apache-2.0) upstream repositories with source commit SHAs preserved, unsafe credential/cookie scripts stripped, and Antigravity CLI compatibility adaptations documented.
- **Idempotent PowerShell synchronization** across isolated AP profiles (`p1`–`p4`) and your ordinary Windows user environment—with `-WhatIf` dry-runs, automatic zip backups, and strict preservation of unmanaged user skills and profile authentication.

---

## Feature Highlights

- **Official Antigravity Agent Skills & Plugin Format:** Every skill uses `<skill-name>/SKILL.md` with validated YAML frontmatter, relative `references/` / `scripts/`, plus `plugin.json`, `agents/`, and `rules/AGENTS.md`.
- **Zero-Symlink Windows 10/11 Native:** Uses standard directory copies and SHA-256 content manifests—no WSL, Bash, or Windows Developer Mode symlink privileges required.
- **Collision-Free Naming:** Resolves upstream slash-command overlaps (e.g., `marketingskills/pricing` → `/mkt-pricing` alongside custom `/pricing`) and excludes 32 duplicative UI clones.
- **7 Orchestration Mode Presets (`/ap-skills`):** Chain skills cleanly across **Founder**, **Product**, **Build**, **Design**, **Growth**, **Research**, and **Ship** modes.
- **Multi-License & Dependency Honesty:** Never assumes one common license across upstream packs, never redistributes source-available Remotion packages, and never falsely reports optional external CLIs as installed.

---

## Skill Categories

| Category | Bundled | Highlights |
| --- | ---: | --- |
| **Catalogue & Voice** | 2 | `/ap-skills` mode selector, `/humanize` natural voice editor |
| **Founder & Product** | 10 | `/founder-review`, `/idea-validation`, `/customer-discovery`, `/product-strategy`, `/prd`, `/pricing`, `/gtm-launch`, `/product-metrics`, `/competitive-intelligence`, `/investor-pitch` |
| **Engineering** | 15 | 8 Superpowers workflows + 7 GStack review/QA workflows *(Experimental on Antigravity CLI)* |
| **Design** | 4 | `/ui-ux-pro-max` (with 20 GSAP presets), `/impeccable`, `/design-taste-frontend`, `/redesign-existing-projects` |
| **Research** | 3 | `/doc-coauthoring`, `/graphify`, `/last30days` |
| **Marketing & Growth** | 10 | `/copywriting`, `/copy-editing`, `/customer-research`, `/content-strategy`, `/marketing-psychology`, `/competitor-profiling`, `/mkt-pricing`, `/launch`, `/cro`, `/seo-audit` |
| **Personal Brand & Social** | 9 | `/brand-profile`, `/voice-builder`, `/social-strategy`, `/content-calendar`, `/linkedin-post-writer`, `/reels-script`, `/carousel-writer`, `/analytics-and-reporting`, `/hook-writer` |
| **Creative & Video** | 4 | `/hyperframes`, `/hyperframes-cli`, `/motion-doctrine`, `/cut-the-curve` *(Remotion excluded from public redistribution; see [External Skills](catalog/EXTERNAL_SKILLS.md))* |
| **Total Bundled** | **57** | **12 Custom + 45 Curated Upstream** |

---

## All Installed Slash Commands

<details>
<summary>Expand full 57-command directory</summary>

- **Catalogue & Utility:** `/ap-skills`, `/humanize`
- **Founder & Product:** `/founder-review`, `/idea-validation`, `/customer-discovery`, `/product-strategy`, `/prd`, `/pricing`, `/gtm-launch`, `/product-metrics`, `/competitive-intelligence`, `/investor-pitch`
- **Engineering (Superpowers):** `/brainstorming`, `/writing-plans`, `/test-driven-development`, `/systematic-debugging`, `/verification-before-completion`, `/requesting-code-review`, `/using-git-worktrees`, `/dispatching-parallel-agents`
- **Engineering (GStack — Experimental):** `/office-hours`, `/plan-ceo-review`, `/plan-eng-review`, `/plan-design-review`, `/plan-devex-review`, `/review`, `/qa`
- **Design:** `/ui-ux-pro-max`, `/impeccable`, `/design-taste-frontend`, `/redesign-existing-projects`
- **Research:** `/doc-coauthoring`, `/graphify`, `/last30days`
- **Marketing & Growth:** `/copywriting`, `/copy-editing`, `/customer-research`, `/content-strategy`, `/marketing-psychology`, `/competitor-profiling`, `/mkt-pricing`, `/launch`, `/cro`, `/seo-audit`
- **Personal Brand & Social:** `/brand-profile`, `/voice-builder`, `/social-strategy`, `/content-calendar`, `/linkedin-post-writer`, `/reels-script`, `/carousel-writer`, `/analytics-and-reporting`, `/hook-writer`
- **Creative & Motion:** `/hyperframes`, `/hyperframes-cli`, `/motion-doctrine`, `/cut-the-curve`

</details>

---

## Founder and Product Toolkit

Built from first principles to prevent hallucinated TAM numbers or fake validation:
- **Strict Evidence Tags:** Every claim is tagged `[Verified]`, `[Observed]`, `[Hypothesis]`, or `[Unverified]`.
- **No Fabricated Inputs:** Missing metrics in `/investor-pitch`, `/pricing`, or `/brand-profile` emit explicit `[FOUNDER INPUT NEEDED]` placeholders.
- **Actionable Deliverables:** `/founder-review` ends with a 7-day falsification test; `/prd` outputs `Given/When/Then` acceptance criteria; `/product-metrics` enforces closed-window KPI formulas.

See [docs/CUSTOM_SKILLS.md](docs/CUSTOM_SKILLS.md) for the complete reference.

---

## Engineering and Design Capabilities

- **Engineering (`superpowers` + experimental `gstack`):** Brainstorming before code, structured implementation plans, strict RED-GREEN-REFACTOR TDD, root-cause debugging, git worktree isolation, parallel subagent dispatch, and multi-lens plan/diff reviews.
  > **Experimental Status:** All 7 GStack skills (`/office-hours`, `/plan-*-review`, `/review`, `/qa`) are marked **Experimental on Antigravity CLI**. Claude Code hooks and telemetry have been removed, and GStack's `bun`-compiled `browse` binary is **not installed**—browser QA falls back to local test suites and static verification.
- **Design (`ui-ux-pro-max`, `impeccable`, selective `taste`):**
  - `/ui-ux-pro-max`: Offline Python stdlib BM25 engine searching 80 styles, 194 palettes, 74 font pairings, 141 UX guidelines, **20 GSAP presets**, and 23 stacks.
  - `/impeccable`: Full critique, audit, polish, typeset, colorize, layout, animate, harden, and onboard playbooks. *(Optional `impeccable.cmd` engine binary is not pre-downloaded; direct context fallback is active.)*
  - `/design-taste-frontend` & `/redesign-existing-projects`: Non-duplicative frontend architecture and existing-UI upgrade workflows guarded so project framework, brand tokens, and WCAG accessibility always win.

---

## Marketing, Research and Creative Packs

- **Marketing & Personal Brand (`marketingskills` + `social-media-skills`):** Conversion copywriting, copy-editing, customer research, SEO audits, CRO, brand voice extraction (`/brand-profile`, `/voice-builder`), LinkedIn/Reels/carousel scripts, and `/humanize` (without AI-detector evasion or fabricated achievements).
- **Research (`doc-coauthoring`, `graphify`, `last30days`):**
  - `/doc-coauthoring`: Collaborative 3-stage spec and document workflow (zero external dependencies).
  - `/graphify`: Knowledge-graph workflow. *(Optional dependency: `graphifyy` Python package is **NOT installed** by default; install optionally with `pip install graphifyy`.)*
  - `/last30days`: Windows-hardened Python 3.12+ research workflow with browser-cookie scrapers removed. *(Runs keyless sources by default; optional API keys such as `OPENAI_API_KEY`, `XAI_API_KEY`, `BRAVE_API_KEY`, `SCRAPECREATORS_API_KEY` are not configured.)*
- **Creative & Video (`hyperframes`):** HTML/CSS/JS-to-MP4 video authoring and GSAP velocity-matched motion choreography (`/motion-doctrine`, `/cut-the-curve`). *(CLI `npx hyperframes` is not preinstalled globally.)*
- **Excluded / Opt-In External Packs:**
  - `remotion-dev/skills` (`remotion-best-practices`) is **not bundled** due to Remotion's source-available license (`"private": true` package). Eligible users may install directly from upstream (`npx skills add remotion-dev/skills`).
  - `vercel-labs/agent-browser` is **not bundled** because it requires downloading a global CLI and Chromium binary. See [catalog/EXTERNAL_SKILLS.md](catalog/EXTERNAL_SKILLS.md).

---

## Installation Instructions

### Option A: Standalone Agent Skills Sync (Recommended for Windows + AP `p1`–`p4`)

```powershell
git clone https://github.com/goravgumber/ap-skill-studio.git
cd ap-skill-studio

# Preview changes without modifying profiles
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Sync-ApSkills.ps1 -IncludeUserHome -WhatIf

# Sync into AP profiles p1-p4 (plus ordinary Windows user home)
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Sync-ApSkills.ps1 -IncludeUserHome
```

### Option B: Antigravity Plugin Package (`plugin.json`)

This repository ships a validated `plugin.json`, 3 custom subagents (`agents/`), `rules/AGENTS.md`, and 57 bundled `skills/`:

```powershell
agy plugin validate --strict .
agy plugin install .
```

> **Standalone vs. Plugin Note:** `agy plugin validate --strict .` passes with **0 errors and 0 warnings**—every root `SKILL.md` is kept under `20,000` bytes, with long upstream playbooks, laws, and catalogs organized into `references/` for on-demand progressive loading. Option A (`Sync-ApSkills.ps1`) remains recommended when synchronizing isolated `p1`–`p4` profiles via AP.

---

## Windows-Specific Setup

- Runs natively on **Windows 10 and Windows 11** via PowerShell 5.1+ and Python 3.10+ (Python 3.12+ for `/last30days`).
- No WSL, Bash, or symlink permissions required.
- Bash helper scripts inside upstream `superpowers` (`brainstorming/scripts/start-server.sh`, `systematic-debugging/find-polluter.sh`) are optional; `server.cjs` runs directly with Node.js.
- Full guide: [docs/WINDOWS_SETUP.md](docs/WINDOWS_SETUP.md).

---

## AP `p1`–`p4` Synchronization Guide

`Sync-ApSkills.ps1` uses `ap --json where` and `ap --json list` to locate every AP profile home (`<AP_DATA_DIR>\profiles\<name>\home\.gemini\config\skills\`) without touching credentials or `antigravity-cli/` session state:

```powershell
# Validate synced profiles
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Test-ApSkills.ps1 -IncludeUserHome

# Backup a single profile before manual edits
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Backup-ApSkills.ps1 -Profiles p1

# Remove only Studio-managed skills (preserves user-created skills & auth)
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Uninstall-ApSkills.ps1 -IncludeUserHome -WhatIf
```

Inside an active `agy` CLI session, refresh slash commands with `/skills reload`.

---

## Usage Examples

```text
/ap-skills
/founder-review Evaluate a B2B CLI tool that syncs agent skills across isolated Windows profiles.
/prd Spec a profile backup export command with Given/When/Then acceptance criteria.
/ui-ux-pro-max Design tokens for a dense Windows developer CLI dashboard (dark OLED).
/humanize Rewrite this launch announcement in plain, concrete English without hype.
```

---

## Verification & Terminal Output

Actual output from running the repository validation and AP profile synchronization tools on Windows 10 (`agy 1.5.21`):

```text
=== AP Skill Studio Validation Summary ===

label        exists skill_count issues warnings
-----        ------ ----------- ------ --------
canonical      True          58      0        0
p1             True          58      0        0
p2             True          58      0        0
p3             True          58      0        0
p4             True          58      0        0
windows-user   True          59      0        0

=== Probe of Optional / External Dependencies ===
  python                   : True
  git                      : True
  node                     : True
  agy                      : True
  ap                       : True
  bun                      : False
  graphifyy_python_pkg     : False
  agent_browser_cli        : False
  hyperframes_cli          : False
  remotion_cli             : False

All validated skill roots passed cleanly.
```

```text
> agy -p "/test-driven-development Briefly state the 3 core TDD phases..."
1. RED: Write one minimal test for the desired behavior and watch it fail for the expected reason.
2. GREEN: Write the simplest production code needed to pass the test and verify the full suite passes.
3. REFACTOR: Clean up the code (remove duplication, improve names) while keeping all tests green.
Code written before a failing test: Delete it completely—do not keep or adapt it as a reference—and start over from tests.
```

*(Note: local profile count `58` above reflects the user's private local studio installation which also includes opt-in `remotion-best-practices`; this public repository bundles `57` permissively-licensed skills.)*

---

## License and Attribution

- **Original AP Skill Studio code, custom skills, scripts, agents, rules, and docs:** [MIT License](LICENSE) — Copyright (c) 2026 Gorav Gumber.
- **Bundled third-party skills:** Retain their respective upstream **MIT** or **Apache-2.0** licenses. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) and `notices/` for full license texts, copyrights, commit SHAs, and modification summaries.
- **Excluded packs:** `remotion-dev/skills` (Remotion License) and `vercel-labs/agent-browser` (binary download) are intentionally excluded from redistribution; see [catalog/EXTERNAL_SKILLS.md](catalog/EXTERNAL_SKILLS.md).

---

## Contributing

Contributions are welcome—please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request. Run `python -m pytest` and `agy plugin validate .` to verify skill formatting, link integrity, and license compliance.
