import type { ImageMetadata } from 'astro';

// Eagerly import every placeholder photo so content collections can reference
// images by filename (a plain string in the JSON/frontmatter) and pages can
// resolve that string to the processed ImageMetadata astro:assets needs.
const files = import.meta.glob<{ default: ImageMetadata }>('../assets/img/*.{jpg,jpeg,png,webp}', {
  eager: true,
});

const byName = new Map<string, ImageMetadata>();
for (const [path, mod] of Object.entries(files)) {
  const name = path.split('/').pop();
  if (name) byName.set(name, mod.default);
}

/**
 * Resolve a content-declared image filename (e.g. "voyage-aegean.jpg") to its
 * processed ImageMetadata. Throws at build time if a referenced file is missing,
 * so a typo in content fails loudly rather than shipping a broken image.
 */
export function resolveImage(filename: string): ImageMetadata {
  const img = byName.get(filename);
  if (!img) {
    throw new Error(
      `[LCC] Image "${filename}" not found in src/assets/img. Available: ${[...byName.keys()].join(', ')}`
    );
  }
  return img;
}
