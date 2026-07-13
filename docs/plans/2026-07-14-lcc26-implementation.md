# LCC26 — Luxury Cruise Collective Website Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ship a static, ultra-premium B2B marketing site for Luxury Cruise Collective to GitHub Pages from a new repo `LCC26`, with a front-end-gated Agent Portal.

**Architecture:** Astro 5 static multi-page site. All voyage/vessel/journal content lives in Astro content collections (data, not markup). A small design-token layer in one global CSS file drives every component. Portal gating is a client-side sessionStorage check, structured so real auth (Supabase) can replace it without moving pages. Deploys as built `dist/` to a `gh-pages` branch (auth token lacks `workflow` scope; Actions CI is a documented upgrade).

**Tech Stack:** Astro 5, TypeScript (strict), @fontsource (Cormorant Garamond + Jost), astro:assets for images, Formspree (placeholder endpoint), gh-pages branch deploy, Playwright MCP for verification.

**Spec:** `C:\Users\CS2608\.claude\plans\i-want-to-give-cozy-plum.md` (approved brief). This plan implements it exactly.

## Global Constraints

- **B2B, not D2C.** LCC curates cruises and sells only to retail travel agencies. Public CTA = "Become a partner agency". No consumer booking language.
- **Palette (only these):** navy grounds `#081120` / `#0C1830` / `#12233F`, ivory `#F4EFE6`, cream `#EAE3D4`, gold `#C3A46B` (hover `#D8BC82`), muted text `#93805B` on light / `#8C97A8` on dark. One metallic accent — gold only, never a second accent.
- **Type:** Cormorant Garamond (headlines, editorial, pull-quotes) + Jost (nav, labels, UI, data). Letter-spaced uppercase Jost for kickers/labels. No Inter. Self-hosted via @fontsource.
- **Motion:** slow fades, gentle hover reveals, ONE full-bleed hero media per page. No aggressive parallax. `prefers-reduced-motion` disables all of it.
- **Accessibility:** semantic HTML, keyboard navigable, AA contrast on dark, video muted + poster fallback.
- **Copy ban-list (hard):** "Elevate", "Unlock", "Embark on a journey", "In today's world", "Nestled", "Discover the perfect", "seamless", "curated selection of", "whether you're… or…", breathless adjective stacks, em-dash triads. Curator's first-person-plural voice; understatement; hard facts (guest:crew ratios, ports, capacities) do the boasting. Price deferred/discreet.
- **Design ban-list (hard):** SaaS gradients, drop-shadowed feature-card triptychs, emoji icons, centred-everything hero + pill button, stock "team at laptop" imagery. Benchmark every section against Orient Express / Belmond.
- **No proprietary copy/logos/images from reference brands.** All vessel/voyage names fictional (avoid real ship names); everything is a documented swap-point in `ASSETS.md`.
- **Base path:** site serves at `https://ks-projects-66.github.io/LCC26/` — every internal link/asset must respect `import.meta.env.BASE_URL`.
- **No `.github/workflows/` files in v1** — the gh token lacks `workflow` scope and the push would be rejected. Deploy = `gh-pages` branch. README documents `gh auth refresh -s workflow` upgrade path.

---

## File Structure

```
C:\Users\CS2608\LCC26\
├── astro.config.mjs                  # site/base for GH Pages
├── package.json / tsconfig.json
├── README.md                         # setup, deploy, asset-swap, auth-upgrade docs
├── ASSETS.md                         # every placeholder → where the real asset goes
├── docs\plans\2026-07-14-lcc26-implementation.md   # this plan
├── public\
│   ├── favicon.svg                   # LCC monogram, gold on navy
│   └── media\hero.mp4               # hero loop (if download succeeds; else Ken Burns fallback)
└── src\
    ├── styles\global.css             # ALL design tokens + base styles (single source)
    ├── assets\img\*.jpg              # downloaded placeholder photography (~15)
    ├── content.config.ts             # zod schemas: voyages, vessels, journal
    ├── content\
    │   ├── voyages\*.json            # 6 voyages
    │   ├── vessels\*.json            # 4 vessels
    │   └── journal\*.md              # 3 posts
    ├── layouts\Base.astro            # <head>, fonts, Nav, Footer, skip-link
    ├── components\
    │   ├── Nav.astro                 # wordmark, links, Agent Portal button (top-right)
    │   ├── Footer.astro
    │   ├── HeroMedia.astro           # video-with-poster OR Ken Burns image
    │   ├── SectionKicker.astro       # letter-spaced gold label + serif heading
    │   ├── VoyageCard.astro
    │   ├── VesselCard.astro
    │   ├── JournalCard.astro
    │   ├── ValueStrip.astro          # B2B "why us"
    │   ├── HowItWorks.astro          # 4-step agency flow
    │   ├── TrustStrip.astro
    │   ├── PortalBand.astro          # dark CTA band
    │   ├── TradeForm.astro           # Formspree partner application
    │   └── FilterBar.astro           # region/type filters (progressive enhancement)
    └── pages\
        ├── index.astro
        ├── about.astro               # The Collective
        ├── partners.astro            # Become a Partner + TradeForm
        ├── voyages\index.astro
        ├── voyages\[slug].astro
        ├── vessels\index.astro
        ├── vessels\[slug].astro
        ├── journal\index.astro
        ├── journal\[slug].astro
        └── portal\
            ├── index.astro           # login gate (placeholder auth)
            └── resources.astro       # gated trade resources
```

**Execution model (per brief):** Fable orchestrates inline foundation (Tasks 1–3), fans out Tasks 4–6 across parallel Sonnet agents + Haiku for docs/boilerplate via the Workflow tool (disjoint file ownership, no worktrees needed), then an Opus adversarial review pass (Task 7), inline fixes and Playwright verification (Task 8), and deploy (Task 9).

---

### Task 1: Scaffold + config (inline, Fable)

**Files:** Create repo dir, `package.json`, `astro.config.mjs`, `tsconfig.json`, `.gitignore`, git init.

- [ ] `npm create astro@latest LCC26 -- --template minimal --no-install --no-git --yes` from `C:\Users\CS2608`
- [ ] `astro.config.mjs`:

```js
// @ts-check
import { defineConfig } from 'astro/config';

export default defineConfig({
  site: 'https://ks-projects-66.github.io',
  base: '/LCC26',
});
```

- [ ] Install: `npm i` then `npm i @fontsource/cormorant-garamond @fontsource/jost` and `npm i -D gh-pages`
- [ ] Add scripts: `"deploy": "astro build && gh-pages -d dist -b gh-pages --nojekyll"`
- [ ] `git init`, first commit: `chore: scaffold Astro project`
- [ ] Verify: `npm run build` succeeds on the minimal template.

### Task 2: Design system + shell (inline, Fable — Opus-tier judgement work)

**Files:** Create `src/styles/global.css`, `src/layouts/Base.astro`, `src/components/Nav.astro`, `src/components/Footer.astro`, `src/components/SectionKicker.astro`, `src/components/HeroMedia.astro`, `public/favicon.svg`.

**Interfaces (later tasks rely on these exactly):**
- CSS custom props: `--navy-950 --navy-900 --navy-800 --ivory --cream --gold --gold-bright --mut-dark --mut-light --font-serif --font-sans --space-1..--space-8 --measure`
- Utility classes: `.kicker` (letterspaced gold label), `.serif-xl/.serif-lg/.serif-md`, `.btn-gold` (outlined gold button), `.section` (vertical rhythm), `.grid-cards`, `.on-light` (cream section variant)
- `Base.astro` props: `{ title: string; description: string; heroSlot?: boolean }` — renders Nav, `<slot/>`, Footer; imports fonts + global.css once.
- `Nav.astro`: wordmark "LUXURY CRUISE COLLECTIVE" (Jost letterspaced, two-line lockup) left; links The Collective `/about`, Voyages `/voyages`, Vessels `/vessels`, Journal `/journal`, For Agents `/partners`; **`.btn-gold` "Agent Portal" → `/portal` pinned top-right**. All hrefs prefixed with `import.meta.env.BASE_URL`.
- `HeroMedia.astro` props: `{ image: ImageMetadata; video?: string; alt: string; height?: 'full' | 'tall' }` — if `video` set: muted looping autoplay `<video>` with `poster`, else slow Ken Burns zoom on the image; both suppressed under `prefers-reduced-motion`.
- `SectionKicker.astro` props: `{ kicker: string; heading: string; align?: 'left' | 'center' }`.

- [ ] Write tokens/global.css with the exact palette hexes from Global Constraints, fluid type scale (Cormorant display sizes via `clamp()`), focus-visible styles, reduced-motion media query killing animation.
- [ ] Build shell components per interfaces above. Nav collapses to a burger below 800px (CSS + minimal inline script; portal button stays visible).
- [ ] Verify: temp index page renders shell; keyboard-tab order sane; commit `feat: design system and site shell`.

### Task 3: Content schemas + placeholder assets (inline, Fable)

**Files:** Create `src/content.config.ts`, `src/assets/img/` (~15 downloaded photos), optionally `public/media/hero.mp4`.

**Interfaces (produced):**

```ts
// src/content.config.ts
import { defineCollection, reference, z } from 'astro:content';
import { glob } from 'astro/loaders';

const voyages = defineCollection({
  loader: glob({ pattern: '*.json', base: './src/content/voyages' }),
  schema: z.object({
    name: z.string(),
    region: z.enum(['Mediterranean', 'Nile & Red Sea', 'Danube', 'Mekong', 'Norwegian Fjords', 'Antarctica', 'Aegean', 'Adriatic']),
    type: z.enum(['ocean', 'river', 'expedition', 'sailing-yacht']),
    vessel: reference('vessels'),
    nights: z.number(),
    route: z.string(),                 // "Venice — Kotor — Corfu"
    hook: z.string(),                  // one-line editorial hook
    heroImage: z.string(),             // filename in src/assets/img
    itinerary: z.array(z.object({ day: z.number(), port: z.string(), note: z.string() })),
    idealClient: z.string(),           // advisor note
    featured: z.boolean().default(false),
    commercial: z.object({ fromRate: z.string(), commission: z.string(), nextDeparture: z.string() }), // gated display
  }),
});

const vessels = defineCollection({
  loader: glob({ pattern: '*.json', base: './src/content/vessels' }),
  schema: z.object({
    name: z.string(),
    type: z.enum(['ocean', 'river', 'expedition', 'sailing-yacht']),
    narrative: z.string(),             // "expresses its destination" character paragraph
    guests: z.number(),
    crew: z.number(),
    suites: z.number(),
    heroImage: z.string(),
    gallery: z.array(z.string()),
    dining: z.string(),
    experiences: z.array(z.string()),
    featured: z.boolean().default(false),
  }),
});

const journal = defineCollection({
  loader: glob({ pattern: '*.md', base: './src/content/journal' }),
  schema: z.object({
    title: z.string(),
    date: z.coerce.date(),
    category: z.enum(['Advisory', 'Launches', 'Destinations']),
    heroImage: z.string(),
    excerpt: z.string(),
  }),
});

export const collections = { voyages, vessels, journal };
```

- [ ] Download ~15 curated dark/luxury maritime photos from Unsplash direct URLs (`images.unsplash.com/...&w=1800&q=80`) into `src/assets/img/` with descriptive names (`aegean-yacht-dusk.jpg`, `danube-night.jpg`, `suite-brass-lamp.jpg`…). Record every URL + attribution in `ASSETS.md` (Task 6 fills the file; keep a scratch list now).
- [ ] Attempt ONE small (<15MB) free-license hero video loop (Pexels/Coverr/Wikimedia). If no reliable download: skip — `HeroMedia` Ken Burns is the designed fallback, and `ASSETS.md` documents the video swap-point.
- [ ] Verify: `npm run build` passes with empty collections; commit `feat: content schemas and placeholder photography`.

### Task 4: Content seeding (Workflow fan-out — Sonnet, copy-critical)

**Files:** Create `src/content/vessels/*.json` (4), `src/content/voyages/*.json` (6), `src/content/journal/*.md` (3).

**Consumes:** schemas from Task 3, image filenames list, copy ban-list.
**Produces:** slugs referenced by pages: vessels `aurelia`, `sirocco`, `polaris-reach`, `saphir`; voyages spread across all four `type` values with 2 `featured`; journal 3 posts (one per category).

- [ ] 4 vessels: fictional names (no real ships), each "expressing its destination", believable intimacy metrics (e.g. river: 36 guests / 40 crew / 18 suites).
- [ ] 6 voyages across river/ocean/expedition/sailing-yacht with real-place routes, 5–7 itinerary stops each, an `idealClient` advisor note, discreet commercials (e.g. `fromRate: "POA"` or "from €9,400 pp", `commission: "12% standard / 15% preferred"`).
- [ ] 3 journal posts (500–700 words, restrained curator voice): one Advisory ("Which Nile for which client"), one Launch, one Destination.
- [ ] Acceptance: `npm run build` validates all against schema; zero ban-list phrases (grep check); commit `feat: seed placeholder collection content`.

### Task 5: Pages + components (Workflow fan-out — 6 parallel Sonnet agents, disjoint files)

Every agent consumes Task 2 interfaces + Task 3 schemas and MUST use `getCollection`, `BASE_URL`-safe links, `Image` from `astro:assets` for photos, and the copy/design ban-lists.

- [ ] **5A Home** — `src/pages/index.astro` + `ValueStrip.astro`, `HowItWorks.astro`, `TrustStrip.astro`, `PortalBand.astro`. Section order exactly per brief: hero (HeroMedia full) → positioning statement (2–3 sentences) → B2B value strip (rates & commission clarity, account manager, collateral, fast quotes, priority allocations) → featured voyages/vessels grid → journal teaser (2 cards) → how-it-works (browse & curate → request quote → we handle logistics → you earn commission) → trust strip → portal band → footer. Primary CTA `.btn-gold` → `/partners`.
- [ ] **5B Voyages** — `voyages/index.astro`, `voyages/[slug].astro`, `VoyageCard.astro`, `FilterBar.astro`. Listing: card grid, client-side filter by region + type (data-attrs, no framework). Detail: hero, hook, route, itinerary as an elegant numbered rail (port + note), idealClient advisor note in a cream `.on-light` aside, vessel cross-link, commercials rendered small/discreet at page end with "Full rates in the Agent Portal" link.
- [ ] **5C Vessels** — `vessels/index.astro`, `vessels/[slug].astro`, `VesselCard.astro`. Detail: full hero, character narrative, **metrics row (guests / crew ratio computed / suites) in large serif numerals**, gallery, dining + experiences, "sails these voyages" cards.
- [ ] **5D Journal** — `journal/index.astro`, `journal/[slug].astro`, `JournalCard.astro`. Editorial layout: `--measure` reading column, serif body, category kicker, date in Jost small caps.
- [ ] **5E About + Partners** — `about.astro` (curation philosophy, standards, why agencies partner — no fake team photos), `partners.astro` + `TradeForm.astro`: Formspree POST to `https://formspree.io/f/YOUR_FORM_ID` (placeholder, flagged in ASSETS.md), fields: agency name, contact, email, phone, country, consortium/network, message; hidden honeypot `_gotcha`; JS fetch submit with inline success/error states (no redirect).
- [ ] **5F Portal** — `portal/index.astro` + `portal/resources.astro`. Login gate: email + access code fields; on submit, if code === `COLLECTIVE-26` (clearly marked demo placeholder in code comment + README) set `sessionStorage.lcc_portal = "1"` and go to resources; else inline error "Not recognised. Contact your account manager." Resources page: inline script at top redirects to `../` (login) when flag absent; content = brochures list (dead `#` links flagged as placeholders), rate card table (Jost, per-voyage commission), co-brandable collateral block, quote request form (Formspree placeholder), account-manager contact card. "Request access" link → `/partners`. Auth swap-path comment: replace gate script with Supabase session check, nothing else moves.
- [ ] Each agent: acceptance = page builds, no ban-list phrases, all links BASE_URL-safe. Single commit per agent's file set after Fable integrates.

### Task 6: Docs + repo hygiene (Workflow — Haiku)

**Files:** Create `README.md`, `ASSETS.md`.

- [ ] README: what the site is (1 para), local dev (`npm i`, `npm run dev`), deploy (`npm run deploy` → gh-pages branch), Formspree swap instructions, portal demo-credential note + Supabase upgrade path, GitHub Actions upgrade (`gh auth refresh -h github.com -s workflow` then add workflow).
- [ ] ASSETS.md: table of EVERY placeholder — each image (file, source URL, attribution, what real asset replaces it), hero video swap-point, Formspree ID, portal access code, all fictional vessel/voyage names, wordmark→logo swap.

### Task 7: Adversarial review pass (Workflow — 3 parallel Opus agents)

- [ ] **Copy audit:** hunt AI-tells (ban-list + register drift), B2C leakage ("book now"), overwrought adjectives. Output: file/line findings.
- [ ] **Design audit:** token violations (rogue hexes, second accents), banned patterns (pill buttons, shadow triptychs, emoji), off-benchmark sections vs Orient Express/Belmond restraint, motion violations.
- [ ] **A11y/robustness audit:** contrast on navy, missing alt/labels, keyboard traps, reduced-motion, BASE_URL-unsafe links, broken collection references.
- [ ] Fable triages findings, applies fixes inline, commits `fix: review pass`.

### Task 8: End-to-end verification (inline, Fable)

- [ ] `npm run build` clean; `npm run preview` (serves under `/LCC26/`).
- [ ] Playwright walk: home renders hero + Agent Portal button top-right on EVERY page; voyage filters work; voyage detail shows itinerary + discreet commercials; vessel metrics row; journal post renders; partner form validates + success state (intercept Formspree POST); `/portal/resources` redirects to login when not authed; demo code logs in and resources render; reduced-motion emulation stops hero motion.
- [ ] Contrast spot-checks (gold-on-navy ≥ AA for text sizes used); fix anything found; commit.

### Task 9: Repo + deploy (inline, Fable)

- [ ] `gh repo create LCC26 --public --source . --push` (pushes `main`; no workflow files present so `repo` scope suffices).
- [ ] `npm run deploy` (gh-pages branch, `--nojekyll`).
- [ ] `gh api repos/ks-projects-66/LCC26/pages -X POST -f "source[branch]=gh-pages" -f "source[path]=/"` (or confirm auto-enabled); wait for build.
- [ ] Verify live: fetch `https://ks-projects-66.github.io/LCC26/` — assets, fonts, images load; spot-check 3 routes; Playwright once against live URL.
- [ ] Report live URL + swap-point summary to Karim.

## Verification (whole-project)

Covered by Tasks 7–9: build + preview + Playwright route-walk + portal-gate check + form check + reduced-motion + live-URL verification. Lighthouse target ≥ ~90 perf/a11y/best-practices on home + one detail page (astro:assets + self-hosted fonts + single hero media should achieve this; if perf < 90, largest images get `loading="lazy"` + tighter `w=` variants).
