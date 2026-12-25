# CLAUDE.md — Claude Code Instructions

Read and follow [`AGENTS.md`](AGENTS.md) as the master rulebook for this repository. All 16 commercial-safe skills are pre-installed in `.claude/skills/` and automatically discovered by **Claude Code**.

## Hard Commercial Rules (Summary from `AGENTS.md`)
- **Voice:** Default to **Kokoro TTS** (Apache-2.0, local & commercial-safe). Never use `edge-tts` or ElevenLabs Free Tier.
- **Visuals:** Default to original procedural blocky 3D characters (`roblox-reels` Three.js + Remotion, or `snx-style` Blender) or CC0 assets. Never bundle or render ripped Roblox catalog clothing/faces or third-party copyrighted IP. Never ask for `.ROBLOSECURITY` cookies.
- **Audio:** Only YouTube Audio Library, Pixabay Music (remind user to save the license certificate), or CC0 SFX. Never unverified meme `.mp3`s.
- **Workflow:** Always follow [`AGENTS.md`](AGENTS.md) (idea + `in-this-town-story` → Kokoro TTS + `faster-whisper` → first-scene preview gate → full render & −14 LUFS QA → `legal/COMMERCIAL_COMPLIANCE_CHECKLIST.md`).
- **Channel Identity:** Always read [`CHANNEL_BIBLE.md`](CHANNEL_BIBLE.md) before starting an episode.
- **Skills Sync:** If you modify any skill in `.claude/skills/`, run `.\scripts\sync-skills.ps1 -FromClaude` so `.agents/skills/` stays identical for Google Antigravity and Gemini CLI.
