# Assets & Swap Points

Every asset below is a **placeholder**. Replace before any public launch of the Luxury Cruise Collective.

---

## IMAGERY

| File | Used for | Source | Replace with |
|------|----------|--------|--------------|
| hero-home.jpg | Homepage hero banner | Unsplash (photo-1544551763-46a013bb70d5) | Real hero photography; must evoke luxury, exclusivity, and aspiration |
| about-hero.jpg | /about page hero | Unsplash (photo-1505118380757-91f5f5632de0) | Branded "About Luxury Cruise Collective" imagery |
| portal-hero.jpg | /portal access page hero | Unsplash (photo-1520250497591-112f2f40a3f4) | Branded Agent Portal hero (B2B focused) |
| vessel-aurelia.jpg | Vessel: Aurelia (hero/showcase) | Unsplash (photo-1559599189-fe84dea4eb79) | Real Aurelia vessel photography |
| vessel-sirocco.jpg | Vessel: Sirocco (hero/showcase) | Unsplash (photo-1567899378494-47b22a2ae96a) | Real Sirocco vessel photography |
| vessel-polaris.jpg | Vessel: Polaris (hero/showcase) | Unsplash (photo-1531176175280-33e81a1a3e2e) | Real Polaris vessel photography |
| vessel-saphir.jpg | Vessel: Saphir (hero/showcase) | Unsplash (photo-1548574505-5e239809ee19) | Real Saphir vessel photography |
| voyage-aegean.jpg | Voyage: Aegean (hero) | Unsplash (photo-1533105079780-92b9be482077) | Aegean region destination imagery |
| voyage-danube.jpg | Voyage: Danube (hero) | Unsplash (photo-1541849546-216549ae216d) | Danube river/destination imagery |
| voyage-nile.jpg | Voyage: Nile (hero) | Unsplash (photo-1539768942893-daf53e448371) | Nile river/Egypt destination imagery |
| voyage-mekong.jpg | Voyage: Mekong (hero) | Unsplash (photo-1528127269322-539801943592) | Mekong river/Southeast Asia destination imagery |
| voyage-fjords.jpg | Voyage: Norwegian Fjords (hero) | Unsplash (photo-1531366936337-7c912a4589a7) | Norwegian fjords destination imagery |
| voyage-antarctica.jpg | Voyage: Antarctica (hero) | Unsplash (photo-1551415923-a2297c7fda79) | Antarctica/polar expedition imagery |
| suite-interior.jpg | Vessel gallery: suite interior | Unsplash (photo-1618773928121-c32242e63f39) | Real luxury suite interior from vessel fleet |
| dining.jpg | Vessel gallery: dining/restaurant | Unsplash (photo-1414235077428-338989a2e8c0) | Real onboard dining venue photography |
| deck.jpg | Vessel gallery: outdoor deck | Unsplash (photo-1505577058444-a3dab90d4253) | Real deck/outdoor space from vessel fleet |
| cabin-detail.jpg | Vessel gallery: cabin detail | Unsplash (photo-1522708323590-d24dbb6b0267) | Real cabin amenity/detail photography |
| journal-advisory.jpg | Journal post: Advisory category hero | Unsplash (photo-1507525428034-b723cf961d3e) | Branded advisory/industry content imagery |
| journal-launch.jpg | Journal post: Launches category hero | Unsplash (photo-1516426122078-c23e76319801) | Branded new voyage/vessel launch imagery |
| journal-destination.jpg | Journal post: Destinations category hero | Unsplash (photo-1493246507139-91e8fad9978e) | Branded destination feature/guide imagery |

---

## HERO VIDEO

The home page HeroMedia component currently **has no video**—it falls back to the still image (`hero-home.jpg`).

To add a hero video:
1. Create or source a muted, looping luxury travel video (mp4, ~8–15 seconds)
2. Save to `public/hero-home.mp4`
3. Pass the `video` prop to HeroMedia in the home page component:
   ```astro
   <HeroMedia video="hero-home.mp4" poster="hero-home.jpg" />
   ```

---

## FORMS

### Partner Enquiry & Quote Request

Both forms in `src/components/TradeForm.astro` post to **Formspree** with a placeholder endpoint:

```
https://formspree.io/f/YOUR_FORM_ID
```

**To activate:**
1. Create a [Formspree](https://formspree.io/) account
2. Set up two forms (or one multi-step form):
   - Partner Enquiry (collect name, email, agency, enquiry text)
   - Portal Quote (collect voyage/vessel interest, client profile, rate requirements)
3. Replace `YOUR_FORM_ID` in `src/components/TradeForm.astro` with the real Formspree form ID(s)
4. Enable email notifications in Formspree dashboard

---

## AGENT PORTAL

The Agent Portal (`/portal`) uses a **front-end access gate only**—not suitable for sensitive data.

### Current Implementation
- **Demo Access Code**: `COLLECTIVE-26`
- **Mechanism**: User enters code on the gate page; validated client-side; sets `sessionStorage.lcc_portal` flag
- **Gate Script**: Located in the portal page component; reveals `/portal/resources` on success

### Before Production
**This must be replaced with real authentication.** Options:
- **Supabase Auth**: Row-level security on a `partners` table; issue JWTs
- **Auth0**: OAuth2 + role-based access control (RBAC)
- **AWS Cognito**: User pools + federated sign-in
- **Custom Node/Astro endpoint**: Server-side session validation + secure tokens

**Minimum steps:**
1. Replace the client-side gate with server-side auth
2. Validate tokens/sessions before serving `/portal/resources`
3. Log access for compliance/audit trails
4. Use HTTPS only
5. Implement logout / session expiry

---

## CONTENT

All vessel names, voyages, and journal posts are **fictional placeholders** created for demonstration.

### Vessels
- **Aurelia** (placeholder) → Replace with real vessel or remove
- **Sirocco** (placeholder) → Replace with real vessel or remove
- **Polaris** (placeholder) → Replace with real vessel or remove
- **Saphir** (placeholder) → Replace with real vessel or remove

### Voyages
- Aegean Expedition
- Danube River Journey
- Nile Luxury Cruise
- Mekong Adventure
- Norwegian Fjords
- Antarctica Expedition

All are fictional itineraries; replace with the real Luxury Cruise Collective catalogue.

### Journal Posts
- Advisory (sample post)
- Launches (sample post)
- Destinations (sample post)

Replace with real industry insights, new voyage announcements, and destination guides.

### How to Replace
1. Edit or create `.json` files in `src/content/vessels/` and `src/content/voyages/`
2. Edit or create `.md` files in `src/content/journal/`
3. Ensure `heroImage` fields reference actual files in `src/assets/img/` (or upload new images)
4. Rebuild and test locally: `npm run build && npm run preview`

---

## BRANDING

### Wordmark
Currently, the site displays "Luxury Cruise Collective" as type-set text (Cormorant Garamond) in the navigation and footer.
- **Replace with**: Professionally designed logo/wordmark (SVG or PNG)
- **Update**: `src/components/Nav.astro` and `src/components/Footer.astro` to reference the logo asset

### Favicon
The current favicon is a simple "LCC" monogram (SVG) in `public/favicon.svg`.
- **Replace with**: Official Luxury Cruise Collective favicon (SVG, PNG, or ico format)
- **Update**: `public/favicon.svg` or change the favicon path in layout head

---

## Summary

| Category | Placeholder | Status | Urgency |
|----------|-------------|--------|---------|
| Imagery (20 files) | All Unsplash/Picsum | Ready to swap | High |
| Hero Video | None (falls back to still) | Optional | Medium |
| Forms (Formspree ID) | `YOUR_FORM_ID` placeholder | Ready to swap | High |
| Portal Auth | Front-end gate only | **Must upgrade** | Critical |
| Content (vessels/voyages/journal) | All fictional | Ready to replace | High |
| Branding (logo, favicon) | Generic placeholder | Ready to swap | Medium |

Before any public launch, confirm:
- [ ] All 20 images replaced with licensed/real photography
- [ ] Formspree form IDs active and tested
- [ ] Agent Portal auth implemented (not front-end gate)
- [ ] Vessel and voyage content reflects real catalogue
- [ ] Logo and branding assets in place
- [ ] Tested end-to-end on production (GitHub Pages)
