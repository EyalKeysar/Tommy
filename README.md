# Tommy — "In This Town / In This World" Commercial Shorts Studio

An open-source, **commercial-safe**, **multi-AI** workspace for producing monetizable vertical (9:16) **"In This Town..."** and **"In This World..."** 3D animated story Shorts for YouTube, TikTok, and Instagram Reels.

Works out of the box with **Google AI** AND **Claude**:
- **Google Antigravity** (reads `AGENTS.md`, `GEMINI.md`, and `.agents/skills/`)
- **Google Gemini CLI** (`@google/gemini-cli` — reads `GEMINI.md`, `AGENTS.md`, and `.agents/skills/`)
- **Google Gemini API / AI Studio** (`google-genai` SDK — optional multimodal video QA & script helpers)
- **Claude Code** (reads `CLAUDE.md` and `.claude/skills/`)

Everything bundled in this repository is verified for **commercial YouTube monetization**—no ripped Roblox catalog assets, no unverified meme MP3s, and no non-commercial free-tier voice traps.

> **Before publishing your first monetized video, read [`legal/README.md`](legal/README.md) and run through [`legal/COMMERCIAL_COMPLIANCE_CHECKLIST.md`](legal/COMMERCIAL_COMPLIANCE_CHECKLIST.md).**

---

## Quick Start (Windows)

### 1. Check & install local tools
Run the setup script in PowerShell:
```powershell
.\scripts\setup-windows.ps1
```
To install missing tools (Git, Python, Node, FFmpeg, Blender, **Gemini CLI**, optional **Claude Code**, plus the Python `.venv` with **Kokoro TTS**, `faster-whisper`, and `google-genai`):
```powershell
.\scripts\setup-windows.ps1 -Install
```

### 2. Open with your preferred AI agent
| AI Tool | How to Launch | Auto-Loaded Files |
|---|---|---|
| **Google Antigravity** | Open this `Tommy` folder as your workspace | `AGENTS.md`, `GEMINI.md`, `.agents/skills/` |
| **Google Gemini CLI** | `cd Tommy` then run `gemini` | `GEMINI.md`, `AGENTS.md`, `.agents/skills/` |
| **Claude Code** | `cd Tommy` then run `claude` (or Claude Desktop → **Code**) | `CLAUDE.md`, `.claude/skills/` |

### 3. Make your first Short
Prompt your agent:
> *"Use `in-this-town-story` to pitch 5 original 'In this town' rules, score them, and let me pick one."*
>
> *"Build episode 01 in `episodes/01-shadow-lies/` using `roblox-reels` (Three.js + Remotion) with original blocky characters and Kokoro TTS."*

---

## What's Inside

| Path | Purpose |
|---|---|
| [`AGENTS.md`](AGENTS.md) | Universal master instructions for all AI agents (enforces commercial-safe voice, assets, and quality gates) |
| [`GEMINI.md`](GEMINI.md) | Google Antigravity & Gemini CLI instructions (includes multimodal video QA workflow) |
| [`CLAUDE.md`](CLAUDE.md) | Claude Code instructions |
| [`.agents/skills/`](.agents/skills/) | 16 verified commercial-safe skills for **Google Antigravity, Gemini CLI, Codex, OpenCode** |
| [`.claude/skills/`](.claude/skills/) | Identical 16 skills for **Claude Code** (keep synced via `.\scripts\sync-skills.ps1`) |
| [`CHANNEL_PLAN.md`](CHANNEL_PLAN.md) | Full tool list, hardware requirements, and day-by-day launch plan |
| [`CHANNEL_BIBLE.md`](CHANNEL_BIBLE.md) | Your channel's recurring hero character, voice, caption style, and analytics learnings |
| [`legal/`](legal/README.md) | Complete legal & monetization guide, IP rules, compliance checklist, and verbatim upstream licenses |
| [`scripts/setup-windows.ps1`](scripts/setup-windows.ps1) | Windows environment checker & installer (supports Gemini CLI & Claude Code) |
| [`scripts/sync-skills.ps1`](scripts/sync-skills.ps1) | Syncs `.agents/skills/` and `.claude/skills/` after any skill edit |
| [`episodes/`](episodes/) | Working directory for your generated Shorts |

---

## Included Skills (`.agents/skills/` & `.claude/skills/`)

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
