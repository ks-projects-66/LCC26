# Luxury Cruise Collective

A trade-only (B2B) luxury cruise curation platform that showcases carefully curated voyages and vessels to retail travel agencies. Built with Astro 5, TypeScript, and self-hosted custom fonts for a premium, high-performance experience.

## Tech Stack

- **Framework**: [Astro 5](https://astro.build/)
- **Language**: TypeScript
- **Fonts**: [@fontsource/cormorant-garamond](https://www.npmjs.com/package/@fontsource/cormorant-garamond) + [@fontsource/jost](https://www.npmjs.com/package/@fontsource/jost) (self-hosted)
- **Hosting**: [GitHub Pages](https://pages.github.com/) (`gh-pages` branch)
- **Deployment**: `gh-pages` npm package

## Local Development

### Prerequisites
- Node.js (v18 or higher recommended)

### Setup and Commands

```bash
# Install dependencies
npm install

# Start development server
# Note: Runs at http://localhost:4321/LCC26/ (includes base path)
npm run dev

# Build for production
npm run build

# Preview production build locally
npm run preview
```

## Project Structure

```
src/
  ├── pages/              # Page routes (.astro files)
  ├── components/         # Reusable Astro components
  ├── content/            # Content collections (managed by Astro)
  │   ├── voyages/        # Voyage definitions (JSON)
  │   ├── vessels/        # Vessel definitions (JSON)
  │   └── journal/        # Blog posts (Markdown)
  ├── content.config.ts   # Content schema and collection definitions
  ├── lib/                # Utility functions (e.g., images.ts)
  ├── styles/             # Global CSS
  └── assets/
      └── img/            # Placeholder images (~20 files)
```

### Key Configuration
- `astro.config.mjs`: Configures site URL and base path (`/LCC26`)
- `src/content.config.ts`: Defines schema for voyages, vessels, and journal posts

## Editing Content

### Adding or Editing a Voyage
1. Create or edit a `.json` file in `src/content/voyages/` (e.g., `mediterranean-escape.json`)
2. Match the voyage schema in `src/content.config.ts`:
   - `name`, `region`, `type`, `vessel`, `vesselSlug` (optional), `nights`, `route`, `hook`
   - `heroImage`: reference a filename from `src/assets/img/` (e.g., `voyage-aegean.jpg`)
   - `itinerary`: array of day objects with `day`, `port`, `note`
   - `idealClient`, `featured`, `commercial` (rates, commission, next departure)

### Adding or Editing a Vessel
1. Create or edit a `.json` file in `src/content/vessels/` (e.g., `ms-aurelia.json`)
2. Match the vessel schema:
   - `name`, `type`, `narrative` (character description), `guests`, `crew`, `suites`
   - `heroImage`, `gallery`: filenames from `src/assets/img/`
   - `dining`, `experiences` (array), `featured`

### Adding or Editing a Journal Post
1. Create or edit a `.md` file in `src/content/journal/` (e.g., `2027-01-first-sailing.md`)
2. Include frontmatter:
   ```yaml
   ---
   title: Post Title
   date: 2027-01-15
   category: Advisory | Launches | Destinations
   heroImage: journal-advisory.jpg
   excerpt: One-line summary
   ---
   ```
3. Write the post body in Markdown below the frontmatter

## Swapping Placeholders

**All imagery, video, forms, and authentication are currently placeholders.** Before any public launch, replace them as documented in [ASSETS.md](./ASSETS.md).

Key swap-points:
- **Images**: ~20 placeholder images in `src/assets/img/`; see [ASSETS.md](./ASSETS.md) for the full list and sources
- **Hero Video**: Optional; configure in the home page's HeroMedia component
- **Formspree Forms**: Partner enquiry and portal quote forms (replace the placeholder form ID)
- **Agent Portal**: Front-end gate only; demo code `COLLECTIVE-26`; must be replaced with real auth
- **Content**: All vessel names, voyages, and journal posts are fictional placeholders

## Deployment

### Deploy to GitHub Pages

```bash
npm run deploy
```

This runs `astro build && gh-pages -d dist -b gh-pages --nojekyll`, which:
1. Builds the production site to `dist/`
2. Publishes to the `gh-pages` branch
3. Live site: https://ks-projects-66.github.io/LCC26/

**GitHub Pages Configuration:**
- Ensure the repo settings have GitHub Pages enabled
- Select `gh-pages` branch (root) as the source

### GitHub Actions Workflow (Upgrade Path)

v1 does not include a GitHub Actions workflow because the auth token lacks the `workflow` scope. To enable CI/CD:

```bash
# Refresh GitHub auth with workflow scope
gh auth refresh -h github.com -s workflow

# Then add a CI workflow (e.g., .github/workflows/deploy.yml)
```

See Astro docs for [GitHub Pages + Actions integration](https://docs.astro.build/en/guides/deploy/github/).

## The Agent Portal

The Agent Portal (`/portal`) currently features a **front-end access gate only** — not secure for sensitive data.

- **Demo Access Code**: `COLLECTIVE-26`
- **Mechanism**: Gate script sets `sessionStorage.lcc_portal` flag; reveals `/portal/resources` page
- **Current Use**: Display placeholder resources and documents to logged-in agents

**Upgrade Path (Required Before Production):**
- Replace the front-end gate with real authentication (e.g., Supabase, Auth0, or similar)
- Implement server-side session/JWT validation
- Only then use the portal for sensitive partner data or pricing

## Notes

All content (vessel names, voyages, journal posts) and imagery are **placeholder**. Replace before any public launch to reflect the real Luxury Cruise Collective catalogue and branding.
