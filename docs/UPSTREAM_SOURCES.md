# Upstream Source Audit & Selection Decisions

Every community repository was shallow-cloned with Git hooks disabled and audited for license terms, OS compatibility, external API keys, credential access, and Antigravity CLI tool support before curation.

## Curated & Bundled (11 Upstream Repositories)

1. **`obra/superpowers`** (`22f0b46`, v`7.0.2`, MIT) — Selected 8 core engineering workflow skills (`brainstorming`, `writing-plans`, `test-driven-development`, `systematic-debugging`, `verification-before-completion`, `requesting-code-review`, `using-git-worktrees`, `dispatching-parallel-agents`). Excluded Superpowers plugin meta-skills.
2. **`garrytan/gstack`** (`245281c`, v`1.106.2`, MIT) — Selected 7 planning/review/QA skills (`office-hours`, `plan-ceo-review`, `plan-eng-review`, `plan-design-review`, `plan-devex-review`, `review`, `qa`), explicitly tagged **Experimental on Antigravity CLI**. Removed Claude `!` preamble hooks, telemetry, and `~/.claude/` hardcodes. Excluded 64 iOS/Conductor/browser-binary-bound skills.
3. **`nextlevelbuilder/ui-ux-pro-max-skill`** (`1edeab8`, MIT) — Selected `ui-ux-pro-max` (pure Python stdlib BM25 search across 194 palettes, 80 styles, 74 font pairings, 141 UX rules, 20 GSAP presets, 23 stacks).
4. **`pbakaus/impeccable`** (`e07e9f2`, v`4.13.0`, Apache-2.0) — Selected official `.gemini/skills/impeccable` build with 46 reference playbooks and graceful fallback when `impeccable.cmd` binary is absent.
5. **`tyfarrago-hub/taste`** (`acbb3e9`, MIT) — Selected ONLY `design-taste-frontend` and `redesign-existing-projects`; excluded 32 skills duplicating `impeccable` and `ui-ux-pro-max`. Added Project Precedence Guard.
6. **`anthropics/skills`** (`e4bb5d9`, Apache-2.0) — Selected `doc-coauthoring`. Excluded container-bound document tools (`docx`, `pdf`, `pptx`, `xlsx`, `webapp-testing`) and `claude-api`.
7. **`Graphify-Labs/graphify`** (`d249de3`, v`0.9.124`, Apache-2.0 / MIT) — Selected `graphify` with Windows check; `graphifyy` pip package is optional and not preinstalled.
8. **`mvanhorn/last30days-skill`** (`d82c139`, v`4.8.1`, MIT) — Selected `last30days` with browser-cookie harvesting/Keychain/Bash setup scripts removed and optional API keys documented.
9. **`coreyhaines31/marketingskills`** (`68882ca`, MIT) — Selected 10 core skills (`copywriting`, `copy-editing`, `customer-research`, `content-strategy`, `marketing-psychology`, `competitor-profiling`, `pricing` -> `mkt-pricing`, `launch`, `cro`, `seo-audit`).
10. **`social-media-skills/skills`** (`f28cef2`, MIT) — Selected 9 core personal-brand skills (`brand-profile`, `voice-builder`, `social-strategy`, `content-calendar`, `linkedin-post-writer`, `reels-script`, `carousel-writer`, `analytics-and-reporting`, `hook-writer`) with Truthfulness Guard.
11. **`heygen-com/hyperframes`** (`e023664`, Apache-2.0) — Selected 4 skills (`hyperframes`, `hyperframes-cli`, `motion-doctrine`, `cut-the-curve`) for HTML-to-MP4 and GSAP motion choreography.

## Inspected & Excluded from Public Distribution (2 Repositories)

12. **`remotion-dev/skills`** (`10b5cd0`, v`4.0.548`, Remotion License) — Excluded from public redistribution because `@remotion/skills` is `"private": true` without an OSI MIT/Apache grant and Remotion's License restricts commercial company size and derivative relicensing.
13. **`vercel-labs/agent-browser`** (`9a5f8e8`, v`0.45.0`, Apache-2.0) — Excluded pending explicit user dependency approval for global CLI executable and Chromium download.
