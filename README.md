# Tommy — "In This Town / In This World" Commercial Shorts Studio

An open-source, **commercial-safe** Claude Code workspace for producing monetizable vertical (9:16) **"In This Town..."** and **"In This World..."** 3D animated story Shorts for YouTube, TikTok, and Instagram Reels.

Everything bundled in this repository is verified for **commercial YouTube monetization**—no ripped Roblox catalog assets, no unverified meme MP3s, and no non-commercial free-tier voice traps.

> **Before publishing your first monetized video, read [`legal/README.md`](legal/README.md) and run through [`legal/COMMERCIAL_COMPLIANCE_CHECKLIST.md`](legal/COMMERCIAL_COMPLIANCE_CHECKLIST.md).**

---

## Quick Start (Windows)

### 1. Check & install local tools
Run the setup script in PowerShell:
```powershell
.\scripts\setup-windows.ps1
```
To automatically install missing tools (`winget` + Python virtual environment with Kokoro TTS and `faster-whisper`):
```powershell
.\scripts\setup-windows.ps1 -Install
```

### 2. Open in Claude Code
Open this `Tommy` folder in **Claude Code** (CLI or Claude Desktop → **Code** tab). Claude automatically loads:
- [`CLAUDE.md`](CLAUDE.md) — your channel's commercial-safety rules and workflow
- [`.claude/skills/`](.claude/skills/) — 16 pre-installed skills for story writing, 3D animation, camera, captions, and QA

### 3. Make your first Short
Try prompting Claude:
> *"Use `in-this-town-story` to pitch 5 original 'In this town' rules, score them, and let me pick one."*
>
> *"Build episode 01 in `episodes/01-shadow-lies/` using `roblox-reels` (Three.js + Remotion) with original blocky characters and Kokoro TTS."*

---

## What's Inside

| Path | Purpose |
|---|---|
| [`CLAUDE.md`](CLAUDE.md) | Master instructions for Claude Code (enforces commercial-safe voice, assets, and quality gates) |
| [`CHANNEL_PLAN.md`](CHANNEL_PLAN.md) | Full tool list, hardware requirements, and day-by-day launch plan |
| [`CHANNEL_BIBLE.md`](CHANNEL_BIBLE.md) | Your channel's recurring hero character, voice, caption style, and analytics learnings |
| [`.claude/skills/`](.claude/skills/) | 16 verified open-source Claude skills (see table below) |
| [`legal/`](legal/README.md) | Complete legal & monetization guide, IP rules, compliance checklist, and verbatim upstream licenses |
| [`scripts/setup-windows.ps1`](scripts/setup-windows.ps1) | Windows environment checker & installer |
| [`episodes/`](episodes/) | Working directory for your generated Shorts |

---

## Included Claude Skills (`.claude/skills/`)

| Skill | License | What it does |
|---|---|---|
| `in-this-town-story` | CC-BY-4.0 | Hook rule-test, 11 measured story beats, 7 twist archetypes, pace & line-length checker |
| `roblox-reels` | MIT | Primary code-only engine: procedural blocky 3D characters in Three.js + Remotion + Kokoro TTS |
| `roblox-in-this-town` | MIT | Real Roblox Studio MCP director knowledge + ~75 solved pitfalls |
| `captions` | MIT | Word-synced mobile-first vertical captions |
| `claude-animated-shorts` | MIT | 2D-in-3D animated story shorts + automated `short_qa.py` checker |
| `cartoon-3d-short` | MIT | Stylized 3D cartoon vertical shorts in Three.js + Remotion |
| `growkaz-cutout-tales` | MIT | Cutout-style narrative vertical shorts |
| `snx-style` | MIT | Blender blocky-character look & shading rules |
| `snx-style-camera-movement` | MIT | Blender dynamic camera movement for vertical shorts |
| `snx-style-3d-bugs-check` | MIT | Pre-render 3D clipping/floating/framing QA check for Blender |
| `remotion-best-practices` (+ `captions`, `create`, `multimedia`, `render`, `license`) | Remotion License (free for individuals & teams ≤ 3) | Official Remotion video-in-code guidelines |

Full attribution and modifications are documented in [`legal/THIRD_PARTY_NOTICES.md`](legal/THIRD_PARTY_NOTICES.md).
