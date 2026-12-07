# User-First Figma-Grade UI/UX & React/Next.js Craft

Build web and app interfaces that prioritize **exactly what the user wants**, executed with the discipline of a senior Figma product designer and a performance-obsessed frontend engineer—never generic AI templates or Unicode emoji clutter.

## 0. User Vision First & Pluggable Design Inputs
**Rule #1: User instructions override every default in this guide.**
- **Custom Colors & Aesthetics:** If the user specifies a theme (light, dark, neon, pastel, brutalist, glassmorphic, monochrome, or exact brand hex codes), execute **their exact aesthetic** cleanly while ensuring readable contrast. Use the default 60-30-10 palettes below only when the user does not specify colors.
- **Custom Fonts:** If the user names fonts (`next/font/google`, local `.woff2` via `next/font/local`, `@font-face`, or Google Fonts), bind them straight to `--font-sans` / `--font-display` / `--font-mono`. Use the curated pairings below only as fallbacks.
- **Custom Icons:** Support whatever icon pack or style the user gives (`lucide-react`, Heroicons, Tabler, Phosphor, Material Symbols SVG, custom SVG sprites/files).
- **Custom Images & Media:** Use user-supplied product photos, local assets, CDN URLs, avatars, banners, or SVG artwork directly with crisp `aspect-*` containers, `object-cover` / `object-contain`, explicit `width`/`height` (preventing CLS), and graceful loading/error fallbacks.
- **Custom Layout & Structure:** Honor the user's requested layout, sections, density, and component structure instead of forcing an unrequested template.

## 1. Zero Emojis (Icons Only) & Anti-AI-Slop Rules
- **Strict Zero-Emoji UI Rule:** **NEVER use raw Unicode emojis** (`🚀`, `✨`, `🔥`, `📚`, `❤️`, `✅`, `⚠️`, `🌙`, `🛒`, etc.) anywhere in UI headings, buttons, navigation, badges, feature cards, empty states, or notifications (unless a user explicitly asks for literal emoji characters).
  - **Always use crisp vector icons instead:** Use a consistent SVG icon library (`lucide-react`, Heroicons, Tabler, Phosphor, or user-provided SVGs) or uniform-stroke inline `<svg>` paths (`strokeWidth={1.75–2}`, explicit `viewBox="0 0 24 24"`, `aria-hidden="true"` when paired with text).
- **Banned Unrequested Clichés:** When designing without explicit style instructions, never fall back to purple-to-pink/blue neon gradients, generic glowing dark-mode blobs behind every card, fake "live user toast" spam, or cookie-cutter 3-column feature grids.
- **No visual noise:** Limit competing accent colors, heavy borders, and muddy shadows. Create hierarchy via **spacing, contrast, typography weight, and alignment**.
- **Domain-authentic personality:** Match the product's real purpose (editorial precision for reading/docs, crisp ledger clarity for fintech/analytics, tactile warmth for commerce/consumer apps).

## 2. Deliberate Color Systems & Tokens (Defaults When Unspecified)
- **60-30-10 Rule:**
  - **60% Base Surfaces:** Clean neutral canvas (`#FAF9F6` / `#FFFFFF` light, `#0B0D12` / `#11141B` dark—avoid pure `#000000` or harsh `#FFFFFF` on dark unless requested).
  - **30% Secondary Surfaces & Typography:** Subtle elevated panels, hairline `1px` borders (`rgba` or slate-200/800), muted secondary text with guaranteed readability.
  - **10% Intentional Accent + Semantic States:** One primary brand accent + crisp semantic states (`Success`, `Warning`, `Danger`, `Info`). Never mix 4 competing bright gradients on one screen unless explicitly designed as a multi-brand palette.
- **Accessibility Contrast:** Body text `>= 4.5:1`, large headings/UI controls/borders `>= 3:1` (WCAG AA). Test both light and dark surface tokens.
- **Semantic CSS Variables:** Define `--bg-canvas`, `--bg-surface`, `--bg-elevated`, `--border-subtle`, `--text-primary`, `--text-muted`, `--accent-primary` (and `--font-sans`, `--font-display`, `--font-mono`) so user-supplied themes, fonts, and colors swap cleanly in one place.

## 3. Typography & Visual Hierarchy
- **Fallback `next/font` Pairings (when user hasn't chosen fonts; self-hosted, zero FOUT):**
  - *Modern Product / SaaS:* `Plus Jakarta Sans` or `DM Sans` + `JetBrains Mono` for code/IDs/metrics.
  - *Editorial / Content:* `Instrument Serif` or `Newsreader` headings + `Inter` / `Source Sans 3` body.
  - *High-Density Terminal / Fintech:* `Geist` / `IBM Plex Sans` + `IBM Plex Mono` with `font-variant-numeric: tabular-nums`.
- **Fluid Scale & Measure:** Use clear size/weight jumps (`12px / 14px / 16px / 20px / 28px / 40px+` or `clamp()`), tight tracking on display headings (`-0.025em`), comfortable body line-height (`1.5–1.65`), and `max-w-[65ch]` on long-form text.

## 4. True Multi-Device Responsiveness (320px Mobile -> Ultrawide)
- **Mobile-first layout:** Build for `320px–375px` first, then layer `sm` (`640px`), `md` (`768px`), `lg` (`1024px`), `xl` (`1280px`), `2xl` (`1536px`).
- **Zero horizontal overflow:** Never hardcode fixed pixel widths (`w-[480px]`) without `w-full max-w-[480px]`. Use `min-w-0` on flex/grid children with text truncation.
- **Mobile app ergonomics:**
  - Use `min-h-dvh` (`100dvh`) instead of `100vh` so mobile browser bars don't clip bottom CTAs.
  - Respect notches/home bars (`env(safe-area-inset-bottom)`).
  - Keep interactive buttons/links at least **`44x44px`** touch targets with adequate gap (`>= 8px`).
  - Convert dense desktop tables into clean stacked cards or horizontally scrollable containers with sticky key columns on mobile; keep primary actions in the mobile thumb zone.

## 5. Fast, 60fps Smooth Performance & Next.js Engineering
- **Core Web Vitals targets:** `LCP < 2.5s`, `INP < 200ms`, `CLS < 0.05`.
- **Next.js App Router discipline:**
  - Default to **React Server Components**; push `"use client"` down to small interactive leaves.
  - Lazy-load heavy charts, modals, and animations via `next/dynamic`.
  - Always use `next/image` with explicit `width`/`height` or `aspect-*` containers and accurate `sizes` to prevent CLS.
- **60fps Motion & Transitions:**
  - Animate **only** GPU-composited properties (`transform`, `opacity`)—never animate `width`, `height`, `top`, `left`, or `box-shadow` in loops.
  - Keep micro-interactions snappy (`150ms–220ms cubic-bezier(0.22, 1, 0.36, 1)`), avoid bouncy/distracting perpetual pulse/ping spam, and honor `@media (prefers-reduced-motion: reduce)`.
- **All UI States Designed:** Build intentional loading skeletons (matching final geometry to avoid layout shift), empty states with clear next actions, inline validation, and recoverable error states.

## 6. Interactive Accessibility (A11y) & Multi-Stack UI Parity
- **Keyboard & Screen-Reader Polish:**
  - Modals/drawers trap or manage focus cleanly, close on `Escape` and backdrop click, restore focus to the trigger element, and lock background scroll without layout jitter.
  - Dynamic feedback (toast alerts, filter result counts, bag/cart updates, form validation errors) announces via `aria-live="polite"` without stealing focus.
  - Use semantic elements (`<button type="button">`, `<a href>`, `<nav>`, `<main>`, `<label for>`) and crisp `:focus-visible` outlines (`>= 2px` offset ring).
- **Framework-Agnostic Execution (Use User's Stack):**
  - **Vanilla HTML / CSS / JS:** Single-file or modular static bundles with CSS custom properties, progressive enhancement, native `<dialog>` / ARIA drawers, and zero unrequested runtime dependencies.
  - **Vite React / Vue / Svelte / Astro:** Same token system (`tokens.css`), CSS Grid/Flexbox fluidity, responsive `<picture>` / `loading="lazy"` + explicit `width`/`height`, and framework-idiomatic islands/state.
  - **Mobile WebView / PWA / React Native:** `env(safe-area-inset-*)`, `100dvh`, offline/optimistic UI feedback, thumb-zone primary CTAs, and `>= 40–44px` hit slop.
