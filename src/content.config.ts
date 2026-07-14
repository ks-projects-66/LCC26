import { defineCollection, z } from 'astro:content';
import { glob } from 'astro/loaders';

const REGIONS = [
  'Mediterranean',
  'Nile & Red Sea',
  'Danube',
  'Mekong',
  'Norwegian Fjords',
  'Antarctica',
  'Aegean',
  'Adriatic',
] as const;

const TYPES = ['ocean', 'river', 'expedition', 'sailing-yacht'] as const;

const voyages = defineCollection({
  loader: glob({ pattern: '*.json', base: './src/content/voyages' }),
  schema: z.object({
    name: z.string(),
    region: z.enum(REGIONS),
    type: z.enum(TYPES),
    vessel: z.string(), // operating vessel name for display
    vesselSlug: z.string().optional(), // set only when the vessel is a showcased one, for cross-linking
    nights: z.number(),
    route: z.string(), // "Venice — Kotor — Corfu"
    hook: z.string(), // one-line editorial hook
    heroImage: z.string(), // filename in src/assets/img (e.g. "aegean-yacht-dusk.jpg")
    itinerary: z.array(
      z.object({
        day: z.number(),
        port: z.string(),
        note: z.string(),
      })
    ),
    idealClient: z.string(), // advisor-facing note
    featured: z.boolean().default(false),
    commercial: z.object({
      fromRate: z.string(), // "from EUR 9,400 pp" or "POA"
      commission: z.string(), // "12% standard / 15% preferred"
      nextDeparture: z.string(), // "April 2027"
    }),
  }),
});

const vessels = defineCollection({
  loader: glob({ pattern: '*.json', base: './src/content/vessels' }),
  schema: z.object({
    name: z.string(),
    type: z.enum(TYPES),
    narrative: z.string(), // character paragraph — "expresses its destination"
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
