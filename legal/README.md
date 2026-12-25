# Legal & Commercial Monetization Guide

> **Disclaimer:** This folder is a practical licensing and compliance guide based on the public licenses, terms of service, and platform policies verified on **December 25, 2026**. It is for informational purposes and is not formal legal advice. If your channel grows into a large media business, consult an entertainment/IP attorney.

---

## The Short Answer: Can You Legally Make Money on YouTube With This Repo?

**Yes — provided you follow the 5 rules below.**

Every skill and tool bundled in this repository was audited and selected so that **the finished videos you produce belong to you and can be legally monetized** through YouTube Partner Program (AdSense), sponsorships, TikTok Creator Rewards, and Instagram Reels.

### The 5 Rules for 100% Commercial Safety

1. **Use Kokoro TTS (Apache-2.0) or your own voice — NEVER `edge-tts` or ElevenLabs Free Tier.**
   - Kokoro TTS runs locally under the **Apache-2.0** license: unlimited commercial use, zero royalties, no revenue caps.
   - `edge-tts` scrapes Microsoft Edge's consumer Read Aloud endpoint without commercial authorization.
   - ElevenLabs Free Tier explicitly forbids commercial use (you must upgrade to a paid plan to monetize ElevenLabs audio).
2. **Use Original Procedural Blocky Characters (or CC0 3D Models) — NEVER Ripped Roblox Catalog Items or Copyrighted IP.**
   - Blocky 3D characters you generate procedurally in Three.js or Blender with your own colors/textures are **your original IP**.
   - Never pull copyrighted Roblox shirts, classic faces, hair, or anime/movie characters (like Dragon Ball Z, Disney, Minecraft) into Blender/Three.js renders. See [`ROBLOX_AND_IP_GUIDE.md`](ROBLOX_AND_IP_GUIDE.md).
3. **Use Verified Royalty-Free / CC0 Music & SFX — Save Every License Certificate.**
   - Use **YouTube Audio Library**, **Pixabay Music** (download and save the Pixabay License Certificate for every track in case of automated Content ID claims), or **CC0** audio from Freesound / Kenney / procedural synthesis.
   - We intentionally **removed** 3 unverified meme/music `.mp3` files from the bundled `roblox-reels` skill so you cannot accidentally trigger a Content ID claim.
4. **Stay Within Remotion's Free License Tier (Individuals & Teams ≤ 3 People).**
   - Remotion is **100% free for commercial use** if you are an individual creator or a company with **3 or fewer people**. If your team grows to 4+ people, you must purchase a Remotion Company License (`$25/mo` per creator seat). See [`licenses/LICENSE-remotion-summary.md`](licenses/LICENSE-remotion-summary.md).
5. **Follow YouTube Monetization & AI Disclosure Policies.**
   - YouTube rejects channels that look like **mass-produced, repetitive, low-effort templates** ("Inauthentic Content" / "Repetitious Content" policy). Using an original recurring hero (`CHANNEL_BIBLE.md`), original story rules, real narrative twists, and deliberate editing keeps your channel eligible for YPP.
   - If you ever include realistic AI-generated footage or realistic altered voices of real people, check YouTube Studio's **"Altered or synthetic content"** disclosure box. Stylized blocky 3D animation generally does not require the realistic-media label, but always follow current YouTube Studio guidelines.

---

## Understanding Open-Source Licenses in This Repo

A common worry is: *"If I use an MIT, Apache-2.0, CC-BY-4.0, or GPL-3.0 tool to make a video, do I owe royalties or have to open-source my videos?"*

**No.** Software/skill licenses govern **the code and `.md` files themselves**, NOT the creative videos you render with them:

| License | Applies To | Can I Monetize My Videos? | What Must I Do? |
|---|---|---|---|
| **MIT** | `roblox-reels`, `roblox-in-this-town`, `captions`, `claude-animated-shorts`, `cartoon-3d-short`, `growkaz-cutout-tales`, `snx-style-*`, `faster-whisper` | **Yes — 100% commercial-safe** | Keep the `LICENSE` file in the repo if you redistribute the code/skills. No credit needed in YouTube videos. |
| **Apache-2.0** | Kokoro TTS, `anthropics/skills` | **Yes — 100% commercial-safe** | Keep `LICENSE` / `NOTICE` if redistributing code. Includes an explicit patent grant. No credit needed in videos. |
| **CC-BY-4.0** | `in-this-town-story` (`viewgum`) | **Yes — 100% commercial-safe** | Attribution is required if you redistribute or adapt the *skill files themselves* (already satisfied in `THIRD_PARTY_NOTICES.md`). Original scripts you write are yours. |
| **GPL-3.0** | Blender, FFmpeg (GPL builds), `mcp-for-blender` | **Yes — 100% commercial-safe** | GPL applies only if you distribute modified versions of Blender/FFmpeg itself. Your rendered `.mp4` videos are completely yours. |
| **Remotion License** | Remotion & `remotion-*` skills | **Yes — free for individuals & teams ≤ 3** | Free commercial use up to 3 people; paid license required for for-profit companies with 4+ people. |
| **CC0 1.0 (Public Domain)** | Kenney.nl, Quaternius, Poly Haven, Freesound CC0 | **Yes — 100% commercial-safe** | Zero restrictions; no attribution required (though appreciated). |

---

## Files in This `legal/` Folder

- [`COMMERCIAL_COMPLIANCE_CHECKLIST.md`](COMMERCIAL_COMPLIANCE_CHECKLIST.md) — Quick check before uploading every monetized Short
- [`ROBLOX_AND_IP_GUIDE.md`](ROBLOX_AND_IP_GUIDE.md) — Roblox Terms of Use, trademark rules, and why certain asset-heavy repos were excluded
- [`ASSET_LICENSES_MATRIX.md`](ASSET_LICENSES_MATRIX.md) — Master license table for every skill, tool, voice, 3D model, animation, and audio source
- [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) — Formal copyright notices and list of modifications made to bundled skills
- [`licenses/`](licenses/) — Verbatim upstream license texts
