# Third-Party Notices and License Attribution

AP Skill Studio bundles curated community Agent Skills alongside original skills. **Third-party skills are not relicensed under one common license**—each bundled pack retains its upstream license, copyright, and attribution.

---

## 1. Bundled Upstream Repositories (57 Total Bundled Skills = 12 Custom + 45 Upstream)

| Upstream Repository | Bundled Skills | Source Commit SHA | Version | License | Copyright / Attribution |
| --- | --- | --- | --- | --- | --- |
| [obra/superpowers](https://github.com/obra/superpowers) | 8 (`brainstorming`, `writing-plans`, `test-driven-development`, `systematic-debugging`, `verification-before-completion`, `requesting-code-review`, `using-git-worktrees`, `dispatching-parallel-agents`) | `22f0b463e7a5e579904dd6211a520321035526f7` | `7.0.2` | **MIT** | Copyright (c) 2025 Jesse Vincent |
| [garrytan/gstack](https://github.com/garrytan/gstack) | 7 (`office-hours`, `plan-ceo-review`, `plan-eng-review`, `plan-design-review`, `plan-devex-review`, `review`, `qa`) | `245281c0a80612b6963aae0256df2457ff2c410a` | `1.106.2` | **MIT** | Copyright (c) 2026 Garry Tan |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 1 (`ui-ux-pro-max`) | `1edeab8d34078fe4d785c80889de447ed1c9fa86` | `—` | **MIT** | Copyright (c) 2024 Next Level Builder |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | 1 (`impeccable`) | `e07e9f2b3eab54707a90a5d9c6af9feabfbf44ad` | `4.13.0` | **Apache-2.0** | Paul Bakaus / Impeccable Contributors *(includes distilled MIT platform rules by ehmo and SIL OFL-1.1 reference notice in upstream `NOTICE.md`)* |
| [tyfarrago-hub/taste](https://github.com/tyfarrago-hub/taste) | 2 (`design-taste-frontend`, `redesign-existing-projects`) | `acbb3e9c9051e096cb9e5e5cc1af88d56bc05459` | `—` | **MIT** | Copyright (c) 2026 Ty Farrago |
| [anthropics/skills](https://github.com/anthropics/skills) | 1 (`doc-coauthoring`) | `e4bb5d960d87126ff3b3a8af1a104b7db67560ba` | `—` | **Apache-2.0** | Anthropic (see `notices/anthropics-skills/LICENSE-Apache-2.0.txt`) |
| [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) | 1 (`graphify`) | `d249de367088771edfe9acbc9613583899cafc89` | `0.9.124` | **Apache-2.0 / MIT** | Graphify Labs / Copyright (c) 2026 Safi Shamsi (see `notices/graphify/NOTICE`) |
| [mvanhorn/last30days-skill](https://github.com/mvanhorn/last30days-skill) | 1 (`last30days`) | `d82c139d808e7bf707c77253cc3b90a040f3764a` | `4.8.1` | **MIT** | Copyright (c) 2026 Matt Van Horn |
| [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills) | 10 (`copywriting`, `copy-editing`, `customer-research`, `content-strategy`, `marketing-psychology`, `competitor-profiling`, `mkt-pricing`, `launch`, `cro`, `seo-audit`) | `68882ca594fc09dccb6385118df4b06ded66a26e` | `—` | **MIT** | Copyright (c) 2025 Corey Haines |
| [social-media-skills/skills](https://github.com/social-media-skills/skills) | 9 (`brand-profile`, `voice-builder`, `social-strategy`, `content-calendar`, `linkedin-post-writer`, `reels-script`, `carousel-writer`, `analytics-and-reporting`, `hook-writer`) | `f28cef2b7067ec64e79c9d85421c022c06659e03` | `—` | **MIT** | Copyright (c) 2026 Frank Heijdenrijk |
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | 4 (`hyperframes`, `hyperframes-cli`, `motion-doctrine`, `cut-the-curve`) | `e023664321483be50540828a5fe0ac72e32301c9` | `—` | **Apache-2.0** | HeyGen |

Full upstream license texts and `NOTICE` files are preserved under `notices/<repo-key>/` and each imported skill folder includes `UPSTREAM_NOTICE.txt`.

---

## 2. Summary of Modifications (Apache-2.0 & Adaptation Transparency)

Where upstream files were adapted for Google Antigravity CLI and Windows 10 compatibility:
- **`obra/superpowers`**: Mapped `superpowers:*` cross-references to `/<skill>` slash commands, mapped `TodoWrite` to `update_steps`, and added Windows 10 notes for `.sh` helper scripts.
- **`garrytan/gstack`**: Marked **Experimental on Antigravity CLI**; removed Claude Code `!` preamble shell hooks, telemetry scripts, `bin/mode-handoff-hook*`, `.tmpl` build sources, and `~/.claude/` path hardcodes; mapped `AskUserQuestion` to `ask_question`; noted `browse`/`bun` is not bundled; organized large inline preambles and step workflows into `references/host-preamble-and-context.md` and `references/detailed-workflow.md` to satisfy Antigravity's 24KB plugin loader limit.
- **`ui-ux-pro-max`, `impeccable`, `design-taste-frontend`, `redesign-existing-projects`**: Added a **Project Precedence Guard** so project framework, brand tokens, and WCAG accessibility always take priority; moved `design-taste-frontend` Sections 8–9 into `references/creative-arsenal-and-motion.md`.
- **`graphify`**: Added Windows 10 PowerShell check, prevented silent automatic `pip install` execution, and split inline Steps 1–9 into `references/pipeline-steps.md` and `references/subcommands-and-exports.md`.
- **`last30days`**: Removed browser-cookie login/hook scripts (`box_chrome_login.py`, `capture_brief_hook.py`, `setup-*.sh`, binary sample assets), documented Windows Python 3.12 invocation + optional API keys, and moved the Output Contract / Laws 1–11 and Security & Permissions into `references/output-contract-and-laws.md` and `references/security-and-permissions.md`.
- **`coreyhaines31/marketingskills`**: Renamed `pricing` -> `mkt-pricing` to avoid slash-command collision with custom `/pricing`; moved `marketing-psychology` full model catalog into `references/mental-models-catalog.md` and `seo-audit` detailed checklists into `references/technical-and-onpage-audit.md`.
- **`social-media-skills/skills`**: Added a **Truthfulness Guard** prohibiting fabricated brand facts, testimonials, or engagement metrics.
- **`heygen-com/hyperframes`**: Added notice that `npx hyperframes` CLI is not globally preinstalled.

---

## 3. Excluded Upstream Packs (Not Redistributed Here)

### Remotion (`remotion-dev/skills`) — Excluded Due to Source-Available / Commercial License
- **Upstream Repository:** `https://github.com/remotion-dev/skills` (Commit `10b5cd071dbddba63e0cf14f651a0dea529eae53`, version `4.0.548`)
- **Upstream Status:** `@remotion/skills` `package.json` is marked `"private": true` without an OSI MIT/Apache license file; Remotion itself is governed by the **Remotion License** (free for individuals, teams with ≤3 employees, non-profits, or non-commercial evaluation; Company License required for larger for-profit organizations, and prohibiting copying/relicensing derivatives).
- **Repository Policy:** To respect Remotion AG's licensing and redistribution terms, `remotion-best-practices` is **not redistributed** in this public repository. Eligible users may install it directly from upstream (`npx skills add remotion-dev/skills`).

### Agent Browser (`vercel-labs/agent-browser`) — Excluded Pending Dependency Approval
- **Upstream Repository:** `https://github.com/vercel-labs/agent-browser` (Commit `9a5f8e8a88ad01f63ec775c30773e506bd5c23e`, version `0.45.0`, **Apache-2.0**)
- **Repository Policy:** Requires installing a global CLI executable and Chromium browser binary; not bundled here.
