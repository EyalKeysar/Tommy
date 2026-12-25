# Roblox, Copyright & Intellectual Property Guide

Because the *"In This Town..."* format became famous with a blocky Roblox-style aesthetic, understanding the exact legal line between **"inspired by a blocky toy style"** and **"using Roblox Corporation's copyrighted assets"** is essential for a monetized YouTube channel.

---

## 1. The Safest Commercial Path: Original Blocky Characters (Recommended)

**Copyright does NOT protect the general idea of blocky 3D toy characters** (boxes, cylinders, simple limbs, bright colors, deadpan narration, "In this town..." speculative fiction).

When you use **`roblox-reels` (Three.js + Remotion)** or **`snx-style` (Blender)** with:
- Procedurally generated blocky characters (built from simple geometric primitives)
- Your own color palettes, procedural patterns, or self-drawn shirt/face textures
- **CC0** environment props from [Kenney.nl](https://kenney.nl), [Quaternius](https://quaternius.com), or [Poly Haven](https://polyhaven.com)

...then **100% of the visual artwork is original IP that you own.** You do not depend on Roblox's Terms of Use at all, you can register trademarks, sell merch, and monetize on every platform without third-party IP risk.

---

## 2. If You Use Real Roblox Studio (`roblox-in-this-town` MCP Route)

If you choose to record real Roblox Studio scenes via the official Roblox Studio MCP server:

### What Roblox Allows
- **YouTube Monetization:** Roblox permits creators to record footage of Roblox experiences/Studio scenes and upload them to YouTube, and **allows standard YouTube monetization** (AdSense, channel memberships, sponsorships, donations).
- **Roblox Licensed Audio:** Roblox permits monetized YouTube captures containing tracks from Roblox's official Licensed Music library (though false Content ID flags can occasionally happen and must be disputed).

### What Roblox Restricts
- **No "Video Highlights" Monetization:** You **cannot** monetize a YouTube video if you embed it as an official Video Highlight on a Roblox Experience Details Page.
- **No Trademark Misuse:** Do **not** use the official Roblox logo, "Roblox" in your channel name, or branding that implies Roblox Corporation sponsors, endorses, or owns your channel.
- **No Third-Party IP Inside Roblox:** Even inside Roblox, avoid community free models that infringe external copyrights (e.g., Pokémon, Marvel, Dragon Ball Z, Disney, Squid Game).
- **Account Security:** **Never** give any script or tool your Roblox password or `.ROBLOSECURITY` browser cookie.

---

## 3. Why Certain Popular GitHub Repos Were Intentionally Excluded From This Repo

During our audit on December 25, 2026, we inspected two popular community repos and **chose NOT to bundle their asset folders** in `Tommy`:

1. **`CocajolaOffical/town-story-engine` (MIT code, 160 MB):**
   - Its code is MIT-licensed, **but** its `assets/` folder (~150 MB) bundles pre-downloaded Roblox avatars, Roblox catalog shirts/pants/hair, and classic Roblox faces, and its `new_character.py` downloads additional Roblox catalog items to render inside Blender.
   - **Why excluded:** The repo's MIT license only covers the author's Python scripts—it **cannot** re-license Roblox Corporation's or UGC creators' copyrighted clothing, faces, and meshes for standalone commercial rendering in Blender.
2. **`nocodehack/nocodehack-roblox-engine` (Apache-2.0 code, 40 MB):**
   - Its code is Apache-2.0, **but** its bundled asset pack includes ~50 Roblox hair styles, ~110 Roblox shirts/pants, ~130 classic Roblox faces, and a Dragon Ball Z parody pack (Vegeta, Saiyan armor, etc.).
   - **Why excluded:** Bundling copyrighted Roblox catalog items and third-party anime IP (Dragon Ball Z) creates unnecessary copyright/takedown risk for a commercial YouTube channel.
3. **Unverified Audio & Reference Screenshots Stripped From Bundled Skills:**
   - Removed `huss-huss-huss.mp3`, `in-this-town-huss.mp3`, and `numbers-bgm.mp3` from `roblox-reels/assets/audio/` (viral meme/music audio without verified commercial licenses).
   - Removed 3 viral-video storyboard screenshots (`beats*.jpg`) from `cartoon-3d-short/gold/videos/`.

> **Bottom line:** Keep your repo 100% original or CC0. If you ever want a real Roblox look, use **Route C (`roblox-in-this-town` + official Roblox Studio)** rather than rendering ripped Roblox catalog textures inside Blender.
