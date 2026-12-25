# GEMINI.md — Google Gemini CLI & Antigravity Instructions

Read and follow [`AGENTS.md`](AGENTS.md) as the master rulebook for this repository. All 16 commercial-safe skills are pre-installed in `.agents/skills/` and automatically discovered by **Google Antigravity** and **Gemini CLI**.

## Google AI / Gemini Advantages in This Studio

When running with **Google Antigravity**, **Gemini CLI**, or the **Gemini API**:
1. **Multimodal Visual & Video QA:** After rendering a preview still or finished `out.mp4`, use Gemini's native multimodal vision/video understanding to inspect the actual frames and audio—check for clipping, unreadable captions, weak 1.5-second hooks, and pacing dips before the user uploads.
2. **Zero-Cost Prototyping:** Gemini CLI offers a generous free tier with a Google account, and Google AI Studio / Gemini API allows commercial use on both Free and Paid tiers (note: switch to the **Paid Tier** if you want Google not to train on your prompts/media—see [`legal/ASSET_LICENSES_MATRIX.md`](legal/ASSET_LICENSES_MATRIX.md)).
3. **Optional Gemini API Helpers:** If the user asks to use the Gemini API (`google-genai` SDK) for brainstorming, script scoring, or multimodal QA scripts, store the API key in `keys.env` (gitignored) and **never** commit keys.

## Hard Commercial Rules (Summary from `AGENTS.md`)
- **Voice:** Kokoro TTS (Apache-2.0) or user's own voice only. Never `edge-tts` or ElevenLabs Free Tier.
- **Visuals:** Original procedural blocky 3D characters (`roblox-reels` / `snx-style`) or CC0 props only. Never ripped Roblox catalog assets or copyrighted characters.
- **Audio:** YouTube Audio Library, Pixabay Music (save license certificate), or CC0 SFX only. Never unverified meme `.mp3`s.
- **Skills Sync:** If you modify any skill in `.agents/skills/`, run `.\scripts\sync-skills.ps1` so `.claude/skills/` stays identical.
