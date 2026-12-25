# "In This Town / In This World" Channel — Setup & Production Plan

This is the complete blueprint for launching a commercial, monetizable **"In This Town..." / "In This World..."** Shorts channel using this repository.

---

## 1. Software to Install on Your Windows PC

Run `.\scripts\setup-windows.ps1` to check what is already installed, or `.\scripts\setup-windows.ps1 -Install` to install everything automatically.

### Required (All Free)
| Tool | License | Purpose |
|---|---|---|
| **Git** | GPL-2.0 | Version control & cloning updates |
| **Python 3.11 / 3.12** | PSF | Kokoro TTS, `faster-whisper` word alignment, caption & QA scripts |
| **Node.js (LTS)** | MIT | Remotion + Three.js rendering & story pace checker |
| **FFmpeg** | LGPL/GPL | Video/audio assembly and −14 LUFS loudness mastering |
| **Blender** *(optional if using Three.js/Remotion only)* | GPL-3.0 | Local 3D rendering for `snx-style` Blender scenes |
| **Google Antigravity / Gemini CLI** | Google Terms (Free & Paid tiers) | AI director, coder & multimodal video QA — works natively with `AGENTS.md`, `GEMINI.md`, and `.agents/skills/` |
| **Claude Code** *(optional alternative)* | Commercial subscription | AI director & coder (requires Claude Pro ~$20/mo) — works natively with `CLAUDE.md` and `.claude/skills/` |

### Optional (All Free)
- **VS Code** — inspect scripts, configs, and JSON timelines
- **Audacity** — record your own human voiceover if you ever want to replace TTS
- **DaVinci Resolve (Free)** — manual color grading or final polish
- **Roblox Studio** — only needed if you choose the `roblox-in-this-town` MCP route

---

## 2. Rendering Routes (Pick One Primary Engine)

| Route | Skills Used | Pros | Commercial / IP Safety |
|---|---|---|---|
| **Route A: Three.js + Remotion (Recommended Default)** | `roblox-reels`, `captions`, `remotion-*` | Fast renders on any PC, no Blender needed, Kokoro TTS built in, 100% procedural original characters | **Highest** — 0% Roblox assets, MIT + Remotion Free License (≤3 people) |
| **Route B: Blender 3D** | `snx-style`, `snx-style-camera-movement`, `snx-style-3d-bugs-check` | Richer 3D lighting, shadows, and camera work | **High** — as long as you use original characters & CC0 props (Kenney/Quaternius) |
| **Route C: Real Roblox Studio via MCP** | `roblox-in-this-town` | Authentic Roblox look, ~75 documented pitfalls | **Good** — allowed under Roblox's YouTube video policy, but subject to Roblox ToS & no Roblox branding |

> **Why `town-story-engine` and `nocodehack-roblox-engine` are NOT bundled in this repo:** Both repos bundle dozens/hundreds of megabytes of third-party Roblox catalog clothing, classic Roblox faces, or copyrighted anime parody assets (e.g., Dragon Ball Z). Rendering ripped third-party assets outside Roblox carries IP risk for a monetized channel. See [`legal/ROBLOX_AND_IP_GUIDE.md`](legal/ROBLOX_AND_IP_GUIDE.md).

---

## 3. Day-by-Day Launch Roadmap

### Day 1 — Environment & Voice Setup
1. Run `.\scripts\setup-windows.ps1 -Install`.
2. Open this `Tommy` folder in **Claude Code**.
3. Test Kokoro TTS with a 10-second sample and pick your narrator voice in [`CHANNEL_BIBLE.md`](CHANNEL_BIBLE.md).

### Day 2 — First End-to-End Test Short
1. Prompt Claude: *"Use `in-this-town-story` to give me 10 original 'In this town' rule ideas and score them."*
2. Pick your favorite and render it in `episodes/01-<slug>/` using `roblox-reels`.
3. Watch the final `out.mp4`, check captions and audio, and run [`legal/COMMERCIAL_COMPLIANCE_CHECKLIST.md`](legal/COMMERCIAL_COMPLIANCE_CHECKLIST.md).

### Week 1 — Lock In Channel Identity
1. Design **Tommy** (your original recurring hero) in [`CHANNEL_BIBLE.md`](CHANNEL_BIBLE.md).
2. Download 5–10 background tracks from **YouTube Audio Library** or **Pixabay Music** (save every Pixabay license certificate into `episodes/` or an `assets/licenses/` folder).
3. Produce **5 Shorts** before launching; publish the best 3.

### Week 2+ — Sustainable Production Loop (1–2 Hours per Short)
1. **Script:** Idea → `in-this-town-story` beats + twist + `check.mjs` → approve.
2. **Voice:** Kokoro TTS → `faster-whisper` word timestamps (`words.json`).
3. **Preview Gate:** Render scene 1 (first 5–10s) → approve hook & framing.
4. **Full Render & Mix:** Render full 9:16 video → master audio to −14 LUFS → QA pass.
5. **Publish & Learn:** Upload to YouTube Shorts, TikTok, Reels; every 10 videos, log retention in `CHANNEL_BIBLE.md`.

---

## 4. Cost Breakdown
- **Google Gemini CLI / Antigravity:** **$0** to start (free tier available; optional Google AI / Gemini API pay-as-you-go if you want private non-training API usage)
- **Claude Pro (optional, if using Claude Code):** ~$20/month
- **Skills, Remotion (≤3 people), Three.js, Blender, FFmpeg, Kokoro TTS, Whisper, CC0 assets:** **$0**
