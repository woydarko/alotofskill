# claude-skills

Semua skill + plugin Claude Code dalam satu repo. Install sekali jalan.

## Install

```bash
git clone <repo-url> claude-skills && cd claude-skills
./install.sh                 # skills -> ~/.claude/skills + plugin via `claude` CLI
```

Windows:

```powershell
git clone -c core.longpaths=true <repo-url> claude-skills; cd claude-skills
.\install.ps1
```

`core.longpaths` wajib di Windows: `ppt-master` punya path panjang (>260 char kalau folder clone dalam).

Agent lain (folder skill beda, tanpa plugin Claude):

```bash
SKIP_PLUGINS=1 ./install.sh ~/.codex/skills
```
```powershell
.\install.ps1 -Dest "$HOME\.codex\skills" -SkipPlugins
```

Skill dengan nama sama di tujuan ditimpa versi repo. Restart agent setelah install.

## Plugins (`plugins.txt`)

| Plugin | Marketplace |
|---|---|
| caveman | JuliusBrussee/caveman |
| antislop | miqdadbadjuber/anti-slop |
| ecc | affaan-m/ECC |
| superpowers, theme-examples | anthropics/claude-plugins-official |
| ponytail | dietrichgebert/ponytail |
| solidity, battlechain, battlechain-tutorial | Cyfrin/solskill |
| (marketplace saja) | pbakaus/impeccable |

## Skills (47)

**Monad / web3 (9)** — `monskill` (entry point), `addresses`, `concepts`, `gas`, `indexer`, `scaffold`, `tooling-and-infra`, `wallet-integration`, `why-monad`

**Midnight Network (4)** — `midnight-api`, `midnight-compact`, `midnight-concepts`, `midnight-network`

**Security / audit (5)** — `bug-bounty`, `bugbounty-superagent`, `solidity-auditor`, `x-ray`, `fizz` (fuzz suite gen)

**Video / motion / audio (10)** — `video-director`, `take-one`, `huashu-motion`, `rossark-motion-skill`, `reanimate`, `argo-guide`, `explainroo`, `real-sound`, `earshot`, `voicestudio`

**Three.js (10)** — `threejs-animation`, `-fundamentals`, `-geometry`, `-interaction`, `-lighting`, `-loaders`, `-materials`, `-postprocessing`, `-shaders`, `-textures`

**Frontend / docs / tools (4)** — `frontend-design`, `playwright`, `ppt-master`, `graphify`

**Workflow / project (5)** — `hackaton`, `game-over-2026`, `pivy-x-content-planner`, `agent-reach`, `agentcash`

## Catatan analisa

- **Butuh dependency luar** (skill ke-copy, tool belum):
  `ppt-master` (`pip install -r skills/ppt-master/requirements.txt`, `.env` dari `.env.example`),
  `reanimate` (bun), `real-sound` (python), `graphify` (pip `graphifyy`),
  `explainroo` / `earshot` / `voicestudio` / `agent-reach` (CLI/app masing-masing),
  `agentcash` (MCP server agentcash).
- **Bergantung plugin**: `hackaton` pakai superpowers + caveman + ponytail.
- **Overlap**: `bug-bounty` vs `bugbounty-superagent`; `solidity-auditor`/`x-ray`/`fizz` vs plugin `solidity`; `frontend-design` vs plugin `antislop`; `playwright` vs ecc e2e.
- **Berat**: `ppt-master` ~68 MB (templates), `rossark-motion-skill` & `take-one` ~10 MB (demo mp4/gif).
- **Tidak ikut**: skill bawaan Claude.ai (`docx`, `pdf`, `pptx`, `xlsx`, `skill-creator`, dll — sudah ada di akun), plugin org claude.ai (`engineering`, `social-media-skills`, dll — aktif lewat akun), `~/.claude/CLAUDE.md` / `RTK.md`.
- Mayoritas skill pihak ketiga (lihat LICENSE di tiap folder). Simpan repo **private**.
