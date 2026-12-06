# alotofskill

This is my personal skill collection for any needs: the skills and Claude Code plugins I use day to day, in one place, so I can install all of them at once on any machine or agent.

It gets updated, but not on a fixed schedule. Skills get added, bumped or dropped whenever I change my own setup.

Most skills here were made by other people. Every skill below links to its original GitHub repo. Star them, use the upstream version if you want the latest, and check each folder's LICENSE.

## Install

Linux / macOS:

```bash
git clone https://github.com/woydarko/alotofskill.git && cd alotofskill
./install.sh                 # skills -> ~/.claude/skills, plus plugins via the `claude` CLI
```

Windows (PowerShell):

```powershell
git clone -c core.longpaths=true https://github.com/woydarko/alotofskill.git; cd alotofskill
.\install.ps1
```

`core.longpaths` is needed on Windows because `ppt-master` has very long file paths.

Other agents (different skills folder, no Claude plugins):

```bash
SKIP_PLUGINS=1 ./install.sh ~/.codex/skills
```

```powershell
.\install.ps1 -Dest "$HOME\.codex\skills" -SkipPlugins
```

Skills with the same name in the target folder are overwritten. Restart the agent after installing.

## Plugins

Installed by the scripts from [`plugins.txt`](plugins.txt) (Claude Code only).

| Plugin | What it does | Source |
|---|---|---|
| caveman | Ultra-terse reply mode that cuts output tokens | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) |
| antislop | Rules that stop generic "AI slop" in code, UI and copy | [miqdadbadjuber/anti-slop](https://github.com/miqdadbadjuber/anti-slop) |
| ecc | Big bundle of agents, skills and commands (reviewers, build fixers, TDD, etc.) | [affaan-m/ECC](https://github.com/affaan-m/ECC) |
| superpowers | Process skills: brainstorming, plans, TDD, debugging, verification | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| theme-examples | Example themes for Claude Code | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| ponytail | "Lazy senior dev" mode: smallest complete change | [dietrichgebert/ponytail](https://github.com/dietrichgebert/ponytail) |
| solidity, battlechain, battlechain-tutorial | Solidity dev and security skills from Cyfrin | [Cyfrin/solskill](https://github.com/Cyfrin/solskill) |
| (marketplace only) | Impeccable design skills marketplace | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) |

## Skills (47)

37 skills are stored in [`skills/`](skills). The 10 marked *fetched* have no license that allows re-sharing, so they are not in this repo: the install scripts clone them straight from the creator's repo (list in [`upstream.txt`](upstream.txt), needs `git`).

### Monad / web3 (fetched)

All from [therealharpaljadeja/monskills](https://github.com/therealharpaljadeja/monskills), fetched at install time.

| Skill | What it does |
|---|---|
| `monskill` | Entry point for building on Monad; routes the agent to the right sub-skill |
| `why-monad` | Why build on Monad and how it compares to other chains |
| `concepts` | Monad architecture that affects devs: async/parallel execution, block states, reserve balance |
| `gas` | How gas pricing works on Monad (charged on gas limit, different base fee) vs Ethereum |
| `addresses` | Known protocol contract addresses on Monad testnet and mainnet |
| `scaffold` | End-to-end guide from idea to production app on Monad |
| `indexer` | Set up an Envio HyperIndex indexer for onchain events |
| `wallet-integration` | Add wallet connect and auth to a Monad frontend with Para (embedded MPC wallets) |
| `tooling-and-infra` | Directory of tools and infra providers that support Monad |

### Midnight Network

All from [mzf11125/midnight_agent_skills](https://github.com/mzf11125/midnight_agent_skills).

| Skill | What it does |
|---|---|
| `midnight-concepts` | Basics of Midnight: zero-knowledge, privacy model, architecture, use cases |
| `midnight-compact` | Compact language for writing privacy-preserving smart contracts |
| `midnight-api` | Midnight APIs for dApps: wallet connector, midnight-js, client generation |
| `midnight-network` | Infra side: validators, indexers, network operations |

### Security / audit

| Skill | What it does | Source |
|---|---|---|
| `solidity-auditor` | Security audit of Solidity code while you develop, with multi-pass loop mode | [pashov/skills](https://github.com/pashov/skills) |
| `x-ray` | Pre-audit `x-ray.md` report: overview, threat model, attack surfaces | [pashov/skills](https://github.com/pashov/skills) |
| `fizz` | Generate Echidna/Medusa fuzz suites from Foundry or Hardhat projects | [pashov/skills](https://github.com/pashov/skills) |
| `bug-bounty` | Authorized bug-bounty workflow: scope, recon, PoC, severity, reports | Custom (mine) |
| `bugbounty-superagent` | Full-spectrum security agent persona for authorized bounty work (web3, web/API, infra) | Custom (mine) |

### Video / motion / audio

| Skill | What it does | Source |
|---|---|---|
| `video-director` | Direct, build and verify short videos written as code (HTML/Canvas/Three.js, GSAP, Remotion) | [win4r/video-director](https://github.com/win4r/video-director) |
| `take-one` | Turn a short request into a finished short film rendered from code, run like a studio team | [talsiach/take-one](https://github.com/talsiach/take-one) |
| `huashu-motion` | Motion graphics, launch videos and explainers as editable code | [alchaincyf/huashu-motion](https://github.com/alchaincyf/huashu-motion) |
| `rossark-motion-skill` | Calm, believable motion for characters, creatures and drawn things | [rossark0/rossark-motion-skill](https://github.com/rossark0/rossark-motion-skill) |
| `reanimate` | Clone an animation from a URL, video, gif or Lottie frame by frame, then verify it | [NiazMorshed2007/reanimate](https://github.com/NiazMorshed2007/reanimate) |
| `argo-guide` | Product demo videos from Playwright scripts with AI voiceover and overlays | [shreyaskarnik/argo](https://github.com/shreyaskarnik/argo) |
| `explainroo` | Explainer videos (MP4) with a locally made voice-over, no API key | [vincentsch/explainroo](https://github.com/vincentsch/explainroo) |
| `earshot` | Lets the agent "listen": judge, pick, trim and compare audio by measurement | [Leonxlnx/earshot](https://github.com/Leonxlnx/earshot) |
| `real-sound` | Realistic soundtracks for code-made videos from real licensed recordings | [Leonxlnx/earshot](https://github.com/Leonxlnx/earshot) |
| `voicestudio` | Local TTS with saved/designed voices, transcription, dubbing via VoiceStudio | [debpalash/VoiceStudio](https://github.com/debpalash/VoiceStudio) |

### Three.js

All from [CloudAI-X/threejs-skills](https://github.com/CloudAI-X/threejs-skills).

| Skill | What it does |
|---|---|
| `threejs-fundamentals` | Scene setup, cameras, renderer, Object3D hierarchy |
| `threejs-geometry` | Built-in shapes, BufferGeometry, custom geometry, instancing |
| `threejs-materials` | PBR, basic, phong and shader materials |
| `threejs-textures` | Texture types, UV mapping, environment maps |
| `threejs-lighting` | Light types, shadows, environment lighting |
| `threejs-loaders` | Loading GLTF, textures, HDR and other assets |
| `threejs-animation` | Keyframe, skeletal and morph-target animation, mixing |
| `threejs-interaction` | Raycasting, controls, mouse/touch input, selection |
| `threejs-shaders` | GLSL, ShaderMaterial, uniforms, custom effects |
| `threejs-postprocessing` | EffectComposer, bloom, DOF, screen effects |

### Frontend / docs / tools

| Skill | What it does | Source |
|---|---|---|
| `frontend-design` | Distinctive, production-grade frontend UI that avoids generic AI look | [anthropics/skills](https://github.com/anthropics/skills) |
| `playwright` | Drive a real browser from the terminal: navigate, fill forms, screenshot, extract | [openai/skills](https://github.com/openai/skills) (based on [microsoft/playwright-cli](https://github.com/microsoft/playwright-cli)) |
| `ppt-master` | Generate full PowerPoint decks (SVG to native PPTX), with templates, images and narration | [hugohe3/ppt-master](https://github.com/hugohe3/ppt-master) |
| `graphify` | Turn code, docs, papers or media into a queryable knowledge graph | [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) |
| `agent-reach` | Read-only access to many platforms (X, Reddit, YouTube, Bilibili, GitHub, etc.) | [Panniantong/Agent-Reach](https://github.com/Panniantong/Agent-Reach) |
| `agentcash` | Call paid x402 APIs with a USDC wallet (enrichment, search, media, email) | [Merit-Systems/agentcash-skills](https://github.com/Merit-Systems/agentcash-skills) (fetched) |

### Personal workflow

| Skill | What it does | Source |
|---|---|---|
| `hackaton` | Hackathon orchestrator on top of superpowers: intake, docs bundle, build, pitch, submission, web3 mode | Custom (mine) |
| `game-over-2026` | Rules, judging and Decentraland SDK7 build guide for the Game Over 2026 game jam | Custom (mine) |
| `pivy-x-content-planner` | Plan and write X/Twitter content for PIVY (privacy-first crypto payments) | Custom (mine) |

## Notes

- Some skills need extra tools that the installer does not set up: `ppt-master` (`pip install -r skills/ppt-master/requirements.txt`), `reanimate` (bun), `earshot` / `real-sound` (the earshot Python package), `graphify` (pip `graphifyy`), `explainroo`, `voicestudio`, `agent-reach` (their own CLI/app), `agentcash` (agentcash MCP).
- `hackaton` expects the superpowers, caveman and ponytail plugins.
- Copies here may be older than upstream. For the newest version of a third-party skill, install it from its source repo.

## License

- My own files (install scripts, `plugins.txt`, `upstream.txt`, this README, and the skills marked "Custom (mine)") are under the [MIT License](LICENSE).
- Every third-party skill folder keeps its creator's license, in the `LICENSE` file inside that folder (MIT for most, Apache-2.0 for `graphify`, `frontend-design` and `playwright`, AGPL-3.0 for `voicestudio`). The root MIT license does not apply to them.
- The 10 *fetched* skills are not in this repo; their terms are whatever their creators set.
