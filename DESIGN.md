# Luxury Cruise Collective — Design System Direction

## Register

Premium, image-led B2B brand site. Design is part of the product: it must establish confidence before the visitor evaluates individual voyages.

## Creative territory

**Mineral Coast** — luminous, calm and exacting. The physical reference is a bound itinerary reviewed at a sunlit stone table beside a quiet harbour in late morning.

## Colour tokens

Use OKLCH as the source of truth.

```css
:root {
  --color-chalk: oklch(0.975 0.006 165);
  --color-porcelain: oklch(0.94 0.010 170);
  --color-mist: oklch(0.86 0.028 170);
  --color-ink: oklch(0.24 0.014 175);
  --color-mineral: oklch(0.48 0.055 175);
  --color-sea: oklch(0.60 0.065 170);
}
```

- Chalk is the default page ground.
- Porcelain and Mist create quiet section changes.
- Ink is the default text colour and may ground the footer or one focused interlude.
- Mineral is the only primary brand/action colour.
- Sea is decorative or large-text only; it does not meet body-text contrast on Chalk.
- Do not use gold, yellow cream, navy grounds, metallic effects or gradients.

## Typography

- Display serif: Gloock Regular.
- Body/UI sans: Manrope 400, 500 and 600.
- Premium licensed alternative: SangBleu Kingdom + Suisse Int'l after live trials.
- Body and all UI stay sans serif. Serif is reserved for headings, subheads, quotations and selected narrative statements.
- Maximum display size: 6rem.
- Minimum display tracking: -0.035em.
- Body line length: 62–72 characters.
- Labels: 0.72–0.75rem, 0.08–0.11em tracking. Do not repeat a label above every section.

## Type scale

```css
--display-xl: clamp(3.5rem, 6vw, 6rem);
--display-lg: clamp(2.6rem, 4.3vw, 4.5rem);
--display-md: clamp(1.8rem, 2.5vw, 2.7rem);
--body-lg: clamp(1.125rem, 1.3vw, 1.35rem);
--body: clamp(1rem, 1vw, 1.125rem);
--small: 0.8125rem;
```

## Layout

- Content width: 1240px; wide media: 1500px.
- Gutter: `clamp(1.25rem, 5vw, 4rem)`.
- Underlying grid: 12 columns desktop, 8 tablet, 4 mobile.
- Spacing scale: 8, 12, 16, 24, 32, 48, 72, 104, 144.
- Vary section spacing according to narrative importance.
- Homepage hero uses split text/image composition rather than centred overlaid copy.
- Prefer editorial rows and featured compositions to repeated equal cards.
- Border radius is 0–12px; no pill controls except true compact tags.

## Imagery

- Natural daylight, accurate colour and open shadow detail.
- Emphasise approaches, anchorages, thresholds, the vessel in place and operational detail.
- People appear through gesture or at distance, not posed lifestyle advertising.
- Required crops: 16:9 hero, separate 4:5 mobile hero, 4:3 listing, 3:2 feature, 4:5 detail.
- Avoid heavy blue grading, oversaturated water, champagne clichés and hotel rooms presented as vessel suites.

## Signature language

- Passage lines represent real routes, steps or relationships only.
- Accurate coordinates may appear in captions; never fabricate them.
- Develop wordmark and monogram around passage/intersection, not nautical symbols.

## Components

- Navigation and full-height mobile menu.
- Primary, secondary and text actions.
- Featured voyage, editorial voyage row and compact comparison row.
- Vessel portrait and quiet capacity band.
- Filter group, active filter, result summary and empty state.
- Route overview and itinerary disclosure.
- Suitability note and commercial summary.
- Journal feature and article metadata.
- Complete form field and validation states.
- Portal sign-in, recovery/access request, session expiry and logout states.

## Motion

- One orchestrated page entrance.
- Short crop reveal instead of permanent Ken Burns motion.
- Navigation changes to a solid Chalk state after the hero.
- Route progression may animate once when relevant.
- No bounce or elastic easing.
- All content visible without JavaScript; reduced-motion alternative required.

## Accessibility

- WCAG 2.2 AA.
- Ink on Chalk contrast is approximately 15.2:1.
- Mineral on Chalk and Chalk on Mineral are approximately 5.9:1.
- 44px minimum touch targets.
- Visible focus, semantic landmarks, correct dialog/menu focus and labelled fields.
- Test 320px width, 200% zoom, forced colours and reduced motion.

## Homepage sequence

1. Split hero.
2. Positioning statement.
3. Editorial collection edit.
4. Evidence-based advisor value section.
5. Vessel portrait.
6. Real four-step relationship sequence.
7. Attributable advisor proof or no testimonial.
8. One journal feature.
9. Separate partnership and portal pathways.

## Hard bans

- Navy/cream/gold luxury formula.
- Repeated kicker + serif heading + card-grid sections.
- Identical bordered cards across unrelated content.
- Gradient text or decorative gradients.
- Glassmorphism, oversized round cards or wide soft shadows.
- Nautical clichés and fabricated coordinates.
- Generic luxury copy or consumer booking language.

## Model handoff

Stay on GPT-5.6 Sol/high until Mineral Coast, typography, wordmark direction, homepage and voyage-detail benchmarks are approved. Switch to GPT-5.6 Terra/high for implementation. Return to Sol/high after the first benchmark implementation and for final polish.

