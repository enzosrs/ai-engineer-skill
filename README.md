# Precision AI Engineer — Clean Coding & User-First UI/UX Skill

[![Agent Skill](https://img.shields.io/badge/Agent_Skill-SKILL.md-2563EB?style=for-the-badge&logo=github&logoColor=white)](#table-of-contents)
[![Compatibility](https://img.shields.io/badge/Works_With-Antigravity_%7C_Claude_%7C_Codex_%7C_Cursor-0F172A?style=for-the-badge)](#supported-ai-agents)
[![UI Standard](https://img.shields.io/badge/UI_Craft-User_First_%7C_Icons_Only_%7C_320px%2B-8B5CF6?style=for-the-badge)](#core-capabilities-and-key-features)
[![Engineering](https://img.shields.io/badge/Engineering-Read_Before_Edit_%7C_Verified-10B981?style=for-the-badge)](#how-it-works)
[![License: MIT](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](LICENSE)
[![Telegram Community](https://img.shields.io/badge/Telegram-devcommunityx-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/devcommunityx)

> **Principal Software Engineer + Staff Figma UI/UX Skill for AI Coding Assistants.**  
> Stops AI from making blind edits, breaking callers, or shipping generic emoji-cluttered "AI slop" templates. Always puts **user-chosen icons, fonts, images, palettes, and layouts first**, enforces crisp SVG icons (zero Unicode emojis), builds responsive UIs (`320px -> 1440px+`), runs tests, and audits blast radius.

---

## 1-Click Install (`npx`)

> **Instant skill install** — zero REA required; puts your custom fonts, icons, images, and themes first with verified responsive code.

```bash
# 1-Click Skill Install (Global — All Detected AI Agents)
npx -y skills add enzosrs/ai-engineer-skill -g -y

# Or install into the current project workspace only
npx -y skills add enzosrs/ai-engineer-skill -y
```

**1-Click Windows Setup (Skill + Node Check + Chrome DevTools MCP):**
```powershell
git clone --depth 1 https://github.com/enzosrs/ai-engineer-skill.git "$env:TEMP\ai-engineer-skill"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ai-engineer-skill\scripts\setup.ps1"
```

---

## Table of Contents

- [1-Click Install (`npx`)](#1-click-install-npx)
- [Why Use Precision AI Engineer?](#why-use-precision-ai-engineer)
- [How It Works](#how-it-works)
- [What Can This Skill Do?](#what-can-this-skill-do)
- [Supported AI Agents & Tech Stacks](#supported-ai-agents-and-tech-stacks)
- [Core Capabilities & Key Features](#core-capabilities-and-key-features)
- [Quick Start & Installation (`add-skill`)](#quick-start-and-installation-add-skill)
- [Setup & Verification Tools](#setup-and-verification-tools)
- [Usage Guide & Prompt Cookbook](#usage-guide-and-prompt-cookbook)
- [Frequently Asked Questions (FAQ)](#frequently-asked-questions-faq)
- [Repository Structure](#repository-structure)
- [Contributing, Community & License](#contributing-community-and-license)

---

## Why Use Precision AI Engineer?

Most AI coding tools hallucinate edits on files they barely read, break sibling consumers, override your design preferences, and spam UI headings with emojis and cliché purple gradients.

| Pain Point | Default AI Behavior | With `precision-ai-engineer` |
| :--- | :--- | :--- |
| **Editing Safety** | Guesses symbols & edits unread files | **Mandatory Read -> Scope -> Edit Gate** |
| **Bug Fixes** | Patches surface symptoms silently | **Traces `Trigger -> State -> Sink` Root Cause** |
| **User Customization** | Overrides your theme with generic defaults | **User Colors, Fonts, Icons & Images Always Win** |
| **Iconography** | Drops raw Unicode emojis everywhere | **Strict Zero-Emoji Rule (Crisp Vector SVGs Only)** |
| **Responsiveness** | Looks okay at 1440px, overflows at 320px/375px | **Tested Fluidity Across `320px`, `375px`, `768px`, `1440px+`** |
| **Post-Edit Check** | Claims "Done" without running checks | **Typecheck + Lint + Tests + `git diff` Blast-Radius Audit** |

---

## How It Works

```text
0. Lock User Vision First (Honor Custom Colors, Fonts, Icons, Images, Layout & Scope)
      │
      ▼
1. Read Target File + Shared Types + All Callers Before Writing 1 Line of Code
      │
      ▼
2. Design Minimal Root-Cause Patch or Pluggable Tokenized UI (Zero Emojis, SVG Icons Only)
      │
      ▼
3. Apply Surgical Edit (Reuse Helpers, Shallow Nesting, Zero Duplicate Logic)
      │
      ▼
4. Verify After Final Edit (tsc + lint + tests + Responsive Browser Viewports + git diff Audit)
```

### How It Activates & Operates Inside Your Agent
1. **Rule 0 — User Intent Comes First:** Locks your explicit design choices (colors, fonts, custom SVGs, images, layout, framework) first so the agent enhances *your* vision instead of forcing cookie-cutter defaults.
2. **Read-Before-Edit & Scope Control:** Forces the agent to search callers, read full implementations, and touch strictly what you asked for—never deleting unrelated comments or doing surprise rewrites.
3. **Final Verification & Blast-Radius Gate:** Blocks "Done!" claims until tests, `tsc --noEmit`, lint, `git diff` review, and live `320px/375px/768px/1440px` browser checks pass **after** the last edit.

---

## What Can This Skill Do?

| Engineering / UI Task | Concrete Output & Quality Standards |
| :--- | :--- |
| **User-First Figma-Grade Web & App UI** | Builds Next.js, React, Vite, Vue, Astro, or single-file HTML/CSS/JS interfaces plugging in **your** fonts, custom images, brand hexes, and icon packs seamlessly. |
| **Strict Zero-Emoji (Vector Icons Only)** | Never clutters UI buttons, badges, headers, or alerts with Unicode emojis—always uses crisp uniform-stroke SVGs (`lucide-react`, Heroicons, or custom SVG paths). |
| **True Multi-Device Responsiveness** | Guarantees `scrollWidth <= innerWidth` from **`320px` small phones up to `1440px+` desktops**, `100dvh` safe areas, `40–44px+` touch targets, and keyboard/screen-reader A11y (`Escape`, focus traps, `aria-live`). |
| **60fps Performance & Clean States** | Uses Next.js Server Components by default, GPU-only motion (`transform`/`opacity`), explicit image sizing (`CLS < 0.05`), skeletons, empty states, and inline error recovery. |
| **Root-Cause Bug Fixing & Clean Code** | Fixes invariants, async cancellations (`AbortController`), null boundaries, shallow nesting (`<= 3` levels), and extracts duplicated blocks cleanly. |
| **Regression & Caller Blast-Radius Audit** | Traces every downstream type consumer and caller across the repo and verifies all checks pass after the final change. |

---

## Supported AI Agents & Tech Stacks

- **AI Agents:** Antigravity, Claude Code, OpenAI Codex CLI, Cursor, Windsurf, OpenCode
- **Frontend & Full-Stack:** Next.js App Router, React, TypeScript, Tailwind CSS, Vite, Vue, Astro, Svelte, Vanilla HTML/CSS/JS, PWA / Mobile WebView, Node.js / Python APIs

---

## Core Capabilities & Key Features

- **Rule 0 — User-First Authority:** Never fights your creative direction. Bring your own color hexes, light/dark themes, Google/local fonts, Lucide/Tabler/Heroicons/custom SVG icons, and custom photography/assets—they plug directly into semantic CSS variables (`--bg-canvas`, `--accent-primary`, `--font-sans`, etc.).
- **Zero Emojis in UI (Icons Only):** Raw Unicode emojis are strictly barred from UI headings, cards, badges, navbars, buttons, and toasts. Always renders crisp uniform-stroke vector SVGs with accessible `aria-hidden` labels.
- **Figma-Grade Responsive Polish:** Mobile-first (`320px -> 1440px+`), zero horizontal overflow, `100dvh` safe areas, `40–44px+` touch targets, `tabular-nums` alignment, `CLS < 0.05`, `60fps` GPU-composited transitions (`transform`/`opacity`), and keyboard/screen-reader accessibility (`Escape` close, focus management, `aria-live`).
- **Senior Code Craft:** Explicit boundary checks, `AbortController`/cleanup hooks, single-purpose helpers, early returns, and zero unrequested refactors.
- **Blast-Radius Audit:** Never claims victory until tests/linters/viewport checks pass **after** the final edit and every downstream consumer is verified.

---

## Quick Start & Installation (`add-skill`)

### Option 1: Install via Skills CLI (Recommended)

```bash
# Install into your project
npx skills add enzosrs/ai-engineer-skill

# Or install globally across all projects and agents
npx skills add enzosrs/ai-engineer-skill --global
```

### Option 2: Manual Git Clone

| Agent / Environment | Installation Path |
| :--- | :--- |
| **Antigravity / Universal (`.agents`)** | `~/.agents/skills/precision-ai-engineer` (`%USERPROFILE%\.agents\skills\precision-ai-engineer`) |
| **Claude Code** | `~/.claude/skills/precision-ai-engineer` |
| **Cursor** | `~/.cursor/skills/precision-ai-engineer` |
| **OpenAI Codex** | `~/.codex/skills/precision-ai-engineer` |

```bash
git clone https://github.com/enzosrs/ai-engineer-skill.git ~/.agents/skills/precision-ai-engineer
```

### Option 3: One-Command Windows Setup (`setup.ps1`)

Installs the skill to Antigravity/detected agents, checks Node.js, and registers `chrome-devtools-mcp` safely (with config backup):

```powershell
git clone https://github.com/enzosrs/ai-engineer-skill.git
cd ai-engineer-skill
powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
```

---

## Setup & Verification Tools

This skill works out of the box with no mandatory binaries (`no REA required`). To get maximum value from automated post-edit verification:

1. **Project Runtime & Checks:**
   - **Node.js `v20+`**
   - TypeScript (`npx tsc --noEmit`), ESLint (`npm run lint`), Test runner (`vitest` / `jest` / `pytest`)
2. **Optional Live Responsive UI Verification (`chrome-devtools-mcp` / Playwright):**
   Add to your `mcp_config.json` to let the agent inspect live `320px / 375px / 768px / 1440px` layouts automatically:
   ```json
   {
     "mcpServers": {
       "chrome-devtools-mcp": {
         "command": "npx",
         "args": ["-y", "chrome-devtools-mcp@latest"]
       }
     }
   }
   ```

---

## Usage Guide & Prompt Cookbook

```text
1. Custom-Branded Web App (User-First Assets):
"Use precision-ai-engineer to build our SaaS dashboard in Next.js using Satoshi font, #09090B dark canvas, #10B981 accent, Lucide icons (zero emojis), and our product PNGs. Verify 320px to 1440px in Chrome."

2. Surgical Bug Fix + Blast-Radius Safety:
"Read the auth refresh middleware and token store first, fix the concurrent refresh race condition without refactoring unrelated code, run tests, and trace every caller."

3. Single-File HTML Product UI:
"Build a complete single-file responsive bookstore UI with custom SVG covers, dark/light reading themes, bag drawer, and Playwright verification."
```

---

## Frequently Asked Questions (FAQ)

#### Q1: Will this skill reject my custom colors, fonts, or gradients if I ask for them?
**No.** Rule 0 explicitly prioritizes your exact instructions, fonts, icons, images, and aesthetics above everything. The built-in palettes only apply when you don't specify a style.

#### Q2: Does it really prevent emojis in UI components?
**Yes.** It enforces crisp vector/SVG icons everywhere in UI components unless you explicitly ask for literal emoji characters.

#### Q3: Do I need REA (`rea-agents`) installed for this skill?
**No.** `precision-ai-engineer` targets source code authoring, refactoring, and UI/UX engineering directly—no binary/bundle reverse engineering required.

---

## Repository Structure

```text
precision-ai-engineer/
├── SKILL.md                                     # Core rules: User-First, Zero-Emoji, Read->Edit->Verify
├── README.md                                    # Installation, setup, cookbook & documentation
├── LICENSE                                      # MIT License
├── .gitignore
├── scripts/
│   └── setup.ps1                                # One-command installer + Node & DevTools MCP setup
└── references/
    ├── clean-code-principles.md                 # Invariants, boundary validation, concurrency, DRY craft
    ├── ui-ux-craft-nextjs.md                    # Pluggable assets, icons-only rules, responsive & A11y specs
    └── verification-and-blast-radius.md         # Post-edit test gate, git diff review & caller trace
```

---

## Contributing, Community & License

- **Contribute:** Issues and PRs for new framework parity guides (Svelte, Solid, Flutter) or clean-code checklists are welcome!
- **Developer Community:** Join fellow builders & AI engineers on Telegram: [t.me/devcommunityx](https://t.me/devcommunityx)
- **Author:** [enzosrs](https://github.com/enzosrs)
- **License:** [MIT License](LICENSE) — free for personal and commercial projects.

### Star the Repository
If **Precision AI Engineer** keeps your codebase clean and your UI crisp on every screen, please **Star this repository** on GitHub!
