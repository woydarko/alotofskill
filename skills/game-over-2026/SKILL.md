---
name: game-over-2026
description: Rules, judging criteria, submission checklist and Decentraland SDK7 build guide for the "Game Over 2026 - The Final Boss Fight" game jam (itch.io, DCL Regenesis Labs, Nov 24-30 2026). Use when the user works on, plans, builds, deploys or submits a Game Over 2026 / DCLGameOver2026 entry, a Decentraland boss-fight game for this jam, or asks about its rules, prizes, deadline or eligibility.
---

# Game Over 2026: The Final Boss Fight

Sources (read 2026-11-24): itch.io jam page https://itch.io/jam/game-over-2026, official T&C (Notion, effective 2026-11-16) https://confirmed-copper-f3a.notion.site/Game-Over-2026-Terms-Conditions-41b5f96e0b7080fca4c4cf05d29b8ac3, Decentraland docs https://docs.decentraland.org. T&C wins over promo material if they conflict. Re-check the itch page for changes before final submission.

## Brief
Build an epic **final boss fight in Decentraland**, beatable in **≤ 5 minutes** (onboarding + fight + ending). Any genre, mechanic, visual style. Played in-world: no downloadable build needed.

## Key dates
| What | When |
|---|---|
| Build window | Nov 24 – Nov 30, 2026 |
| **Deadline** | **Nov 30, 2026 23:59 UTC** (= Dec 1 06:59 WIB) |
| Deploy freeze | From deadline until winners announced. ANY deploy/undeploy/redeploy to Submission World = **auto-DQ** (unless RGL wrote permission beforehand) |
| Winners | Dec 11, 2026 |
| Payout | ~30 days after announcement + wallet info received |

Organizer: DCL Regenesis Labs Foundation (RGL, Cayman Islands). Free entry. Hashtag `#DCLGameOver2026`. Support: Decentraland Discord https://decentraland.org/discord.

## Prizes ($8,000 USD paid in MANA, top 10)
1st $2,000 · 2nd $1,500 · 3rd $1,000 · 4th $800 · 5th $650 · 6th $550 · 7th $450 · 8th $400 · 9th $350 · 10th $300.
- MANA amount = USD at payout-time rate (fluctuates). One prize per entry.
- Need Ethereum-compatible wallet. No valid wallet/verification within 30 days of request → prize forfeited.
- Team prize goes fully to designated representative's wallet; team splits it themselves (agree before submitting).
- Winner handles own taxes/fees. Fewer than 10 eligible → unawarded prizes kept by RGL.

## Judging (itch.io, 1–5 stars, 7 criteria, EQUAL weight, jury)
1. **Boss Design** – look, feel, stands out as the main enemy.
2. **Boss Mechanics** – interesting attacks, abilities, interactions. *(Tie-breaker #1)*
3. **Gameplay & Controls** – fun, intuitive controls, clear onboarding, responsive. *(Tie-breaker #2)*
4. **Challenge & Victory** – fair, well-paced, rewarding victory (finale, twist, reward, sense of achievement).
5. **Creativity & Originality** – fresh ideas, unexpected twists on the final-boss concept.
6. **World Design & Presentation** – arena, visuals, audio, creative use of Decentraland's environment.
7. **Technical Quality** – smooth perf, reliable mechanics, minimal bugs.

Tie order: Boss Mechanics → Gameplay & Controls → Boss Design → panel/RGL. Only top-10 published; scores hidden. Not every judge sees every entry, so first 30 seconds must sell it.

## Eligibility & team rules
- Worldwide, legal age, legally allowed to use crypto + receive prize.
- Solo or team (no size cap stated). **One competing submission per person and per wallet.** No multiple teams, no alt wallets.
- Every team member + wallet listed in itch submission before deadline.
- RGL / Decentraland Foundation contributors and judges: no prizes; a team including one becomes non-competitive.

## Hard requirements (miss one = ineligible)
- New experience made during Nov 24–30. Reusing code, assets, mechanics, templates, frameworks, **AI tools** is OK if you have rights. Republished old scene with minor changes = not OK. RGL may ask for evidence (keep git history from day 1).
- Deployed to ONE **Decentraland World** (the "Submission World"):
  - *Participant World*: needs a Decentraland NAME (own cost); you keep it public, no access restrictions, through judging + community showcase.
  - *RGL World*: optional free request https://forms.gle/ZYAGY5DxdqAvY7sP9, max 1 per team, ~100 available, not guaranteed; deploy rights revoked after deadline. Request early.
- Recognizable final boss as the central focus; meaningful interactive mechanics to defeat it.
- Clear objective, intuitive onboarding, achievable victory, recognizable ending + satisfying victory moment.
- Complete loop ≤ 5 min. No grinding/farming/long progression. Must NOT depend on a scheduled host/performer/moderator.
- Publicly accessible and working throughout judging. No major bugs blocking completion.
- **Public GitHub repo** with source of the submitted version + clearly identified **open-source license** (choosealicense.com). Public at deadline and through judging. RGL may record commit hash; don't push changes to the submitted version during judging without RGL's OK (work on a branch if you must).
- Third-party assets/code/AI content: license-compliant + attributed.
- No post-deadline changes to externally hosted game data that alter the experience.
- Must follow Decentraland Terms of Use + Content Policy. No malicious code, plagiarism.

## itch.io submission page must include
- Game title + short description
- Submission World name or direct link
- Gameplay instructions + controls
- Names of all creators/team members
- Wallet addresses of all members (non-public field)
- Public GitHub repo link
- Credits for third-party materials
- Recommended: cover image, screenshots, short gameplay trailer
- Non-public survey fields too (DCL experience, background, how you found the jam). Don't affect judging.

## Grants to RGL
You keep IP. RGL + Decentraland Foundation get non-exclusive, worldwide, royalty-free license to show, record, promote the entry (footage, screenshots, trailer) incl. after the jam.

## Build workflow (Decentraland SDK7)
Detailed API notes: [references/dcl-sdk7.md](references/dcl-sdk7.md). Key points:
1. Install **Creator Hub** (https://decentraland.org/download/creator-hub) or CLI `npx @dcl/sdk-commands init` (Node ≥ 20). TypeScript, ECS, entry `export function main()` in `src/index.ts`.
2. AI skills from Decentraland: `npx skills add decentraland/sdk-skills --all` (skills: `create-scene`, `add-interactivity`, `build-ui`, `animations-tweens`, `audio-video`, `player-avatar`, `player-physics`, `npcs`, `game-design`, `optimize-scene`, `multiplayer-sync`, `authoritative-server`). Live-verify via `unity-explorer-mcp` (`npm run start -- --mcp`).
3. Preview: `npm run start` (mobile: `npm run start -- --mobile`). `npm run build` for strict type check.
4. scene.json: `"worldConfiguration": { "name": "<name>.dcl.eth" }`, set `title`, `description`, `navmapThumbnail` (16:9), `spawnPoints` (spawn facing the arena/onboarding).
5. Deploy to World: `npm run deploy -- --target-content https://worlds-content-server.decentraland.org` (wallet signature, free). Or Creator Hub → Publish → PUBLISH TO WORLD.
6. Limits per parcel (n parcels): triangles n×10k, entities n×200, bodies n×300, 200 files/parcel, 50 MB max file, textures power-of-two ≤1024, glTF/GLB only, height ≤330 m. World storage 100 MB per NAME.

## Recommended plan (7 days)
- **Day 1 (Nov 24)**: join jam on itch, request RGL World (or confirm NAME), create GitHub repo + LICENSE (MIT), scaffold scene, deploy hello-world to the World to prove the pipeline.
- **Day 2–3**: boss state machine (intro → phases → defeated), player attack loop, player HP/damage, HUD (boss HP bar, phase, timer). Greybox arena.
- **Day 4**: 2–3 boss attack patterns with telegraphs, phase 2 twist, victory sequence (cutscene/tween/fireworks + "VICTORY" UI + time). Fail → instant retry.
- **Day 5**: art pass (GLB boss, arena), audio (music + hit SFX), onboarding signs/UI (controls in 10 seconds).
- **Day 6**: playtest: fresh player must finish in < 5 min (target 2–4 min incl. onboarding); perf check vs limits; mobile check; optional leaderboard.
- **Day 7 (Nov 30)**: final deploy **hours before** 23:59 UTC (propagation takes minutes), verify in a clean client, tag release commit, write itch page, submit. Then **stop deploying.**

## Design guidance tied to criteria
- Boss readable at a glance: big silhouette, name card intro, HP bar. (Boss Design)
- 3+ distinct, telegraphed attacks, phase change at ~50% HP that changes rules. (Boss Mechanics, tie-breaker #1)
- Use DCL-native input: E/F/1-4 actions, pointer clicks, trigger areas, avatar movement/jump as dodge. Controls shown on screen. (Gameplay & Controls, tie-breaker #2)
- Difficulty: most players win in 1–3 tries; checkpoint between phases; retry without walking back. (Challenge & Victory)
- Twist that only works in Decentraland (avatars, world-scale arena, emotes, multiplayer co-op optional). (Creativity, World Design)
- Stay well under limits, test mobile, no blocking bugs. (Technical Quality)

## Pre-submit checklist
- [ ] World public, loads, spawn point correct, full loop beatable ≤ 5 min by a fresh player
- [ ] Victory moment + clear ending; loss → quick retry
- [ ] No dependence on a live host; works solo
- [ ] GitHub repo public, LICENSE file, README (how to run, controls, credits), commit hash noted
- [ ] Third-party credits in README + itch page
- [ ] itch page: title, description, World name/link, controls, team names, all wallets, repo link, cover + screenshots (+ trailer)
- [ ] Submitted before Nov 30 23:59 UTC
- [ ] After deadline: no deploys, no repo changes to submitted version, World stays public until Dec 11+ and through showcase

## Useful links
SDK101 https://docs.decentraland.org/creator/scenes-sdk7/getting-started/sdk-101 · Interactivity https://docs.decentraland.org/creator/scenes-sdk7/interactivity · UI https://docs.decentraland.org/creator/scenes-sdk7/2d-ui · Networking https://docs.decentraland.org/creator/scenes-sdk7/networking · Publishing https://docs.decentraland.org/creator/scenes-sdk7/publishing · Docs index for agents https://docs.decentraland.org/llms.txt · Leaderboard example https://github.com/decentraland/sdk7-test-scenes/tree/main/scenes/90%2C-9-authoritative-server-leaderboard · Asset catalog https://models.dclregenesislabs.xyz/catalog/asset-catalog.json · Open 3D assets https://opensource3dassets.com/en · Blender add-on https://extensions.blender.org/add-ons/decentraland-tools/ · Scene optimizer https://github.com/decentraland/SceneOptimizer
