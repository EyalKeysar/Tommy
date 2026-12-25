# Third-Party Notices & Attributions

This repository bundles open-source agent skills from the community, mirrored identically in `.agents/skills/` (for Google Antigravity, Gemini CLI, Codex, OpenCode) and `.claude/skills/` (for Claude Code). Each skill retains its original license file inside its skill directory, and verbatim copies of upstream licenses are stored in [`legal/licenses/`](licenses/).

| Bundled Folder | Upstream Repository | Author / Copyright | License | Modifications Made in This Repo |
|---|---|---|---|---|
| `.claude/skills/in-this-town-story` | https://github.com/viewgum/in-this-town-story-skill | viewgum contributors | CC-BY-4.0 | Copied `skills/in-this-town-story/` and `LICENSE` verbatim. |
| `.claude/skills/roblox-reels` | https://github.com/playlikemen/roblox-reels-skill | Copyright (c) 2026 playlikemen | MIT | **Removed** `assets/audio/huss-huss-huss.mp3`, `in-this-town-huss.mp3`, and `numbers-bgm.mp3` to prevent unverified third-party audio / Content ID claims. Added `LICENSE` copy. |
| `.claude/skills/roblox-in-this-town` | https://github.com/laSenu/roblox-in-this-town (via `playlikemen/roblox-reels-skill`) | Copyright (c) 2026 the roblox-in-this-town contributors | MIT | None. |
| `.claude/skills/captions` | https://github.com/fahniazz/shorts-studio-skills (via `playlikemen/roblox-reels-skill`) | Copyright (c) 2026 Fahni | MIT | None. |
| `.claude/skills/cartoon-3d-short` | https://github.com/fahniazz/shorts-studio-skills (via `playlikemen/roblox-reels-skill`) | Copyright (c) 2026 Fahni | MIT | **Removed** 3 third-party reference video storyboard screenshots (`gold/videos/*/*.jpg`) for clean IP hygiene. |
| `.claude/skills/claude-animated-shorts` | https://github.com/mromidev/claude-animated-shorts (via `playlikemen/roblox-reels-skill`) | Copyright (c) 2026 Mr omi | MIT | Upstream bundle omitted reference video frames; unchanged here. |
| `.claude/skills/growkaz-cutout-tales` | https://github.com/playlikemen/roblox-reels-skill | Copyright (c) 2026 Grow With Kaz / playlikemen | MIT | None. |
| `.claude/skills/snx-style`, `snx-style-camera-movement`, `snx-style-3d-bugs-check` | https://github.com/Stupi9/snx-style-skills | Copyright (c) 2026 The Snx style skills contributors | MIT | Copied `LICENSE` into each skill folder. |
| `.claude/skills/remotion-*` (`best-practices`, `captions`, `create`, `multimedia`, `render`, `license`) | https://github.com/remotion-dev/skills | Remotion AG | Remotion License | Copied core video/caption/render skills verbatim. Free for individuals & companies with ≤ 3 people. |

### Attribution Statement for CC-BY-4.0
The `in-this-town-story` skill is adapted/included from [viewgum/in-this-town-story-skill](https://github.com/viewgum/in-this-town-story-skill), licensed under the [Creative Commons Attribution 4.0 International License (CC-BY-4.0)](licenses/LICENSE-in-this-town-story-CC-BY-4.0.txt).
