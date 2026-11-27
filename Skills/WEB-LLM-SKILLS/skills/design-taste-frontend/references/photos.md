# Photographs

A place (café, bakery, guesthouse, shop, studio) is defined by its photographs: two or three on every screen,
preferably the client's own. Software leads with its authentic interface; a photograph there is a real person or real
hardware device. A game leads with its own key art, in-engine shots, or trailer poster. A physical product is shown
in authentic photographs on neutral backdrops. A photograph never stands where an effect, a drawing or an empty box would.

## Where Pictures Come From

1. **The Client's Own Photographs:** The highest priority. Shot on location, in natural daylight. Every `<img>` carries
   accurate `alt` text describing the concrete scene.
2. **Vetted Stand-In Photography:** Licensed Wikimedia Commons or Unsplash photography (CC0, CC BY, CC BY-SA, or public domain).
   Used for detail slots (hands, tools, materials, oven, dough, roasting drum, craft benches).
   - **Strict Vetting Standard:** Every stand-in frame must be evaluated at full size. Reject any photo with soft focus, visible rival business signage, recognizable models posed as fake employees, or generic corporate meeting rooms.
   - **No Mood Filler:** Never substitute a generic sunset or forest shot for an actual product or workshop.
3. **Product Renders:** For hardware or consumer products when the brief explicitly requests 3D, provide authentic 3D cutaways or model renders on flat grounds.

## Photography Rules by Trade Archetype

- **Place (Cafes, Bakeries, Restaurants, Hotels, Studios):**
  A place page requires 8 to 12 authentic photographs across its sections: the room from the door, the counter with the espresso machine or oven, shelves of bread, workshop stands, or guest rooms in daylight. Never open with a generic cup of latte art or empty mood stock.
- **Software / Developer Tools / SaaS:**
  Product UI leads at true scale in an application frame. Photographs are reserved for authentic founder/team portraits or real domain subjects.
- **Physical Product / Tech Hardware:**
  Show the product whole on a clean neutral backdrop from multiple perspectives: front angle, profile, component close-up, and product in use. Hardware with no client photos uses clean stand-in photographs of that exact class of equipment.
- **Gaming:**
  Full-bleed key art or setting photography. If key art is unavailable, set the game title large over a licensed stand-in photograph of its setting (e.g., "flooded coastal town at dusk").

## Performance & Responsive Standards

- **Modern Formats:** Serve images in WebP or AVIF formats.
- **Responsive Sizing (`srcset`):** Provide `1x` and `2x` resolutions (e.g. 1200px and 2400px wide for desktop hero, 390px and 780px for mobile).
- **Zero Layout Shift:** Always declare explicit `width` and `height` attributes (or CSS `aspect-ratio`) on every `<img>` element. Use a subtle neutral background fill (`var(--surface)`) while the image loads.
- **Loading Strategy:**
  - Hero image: Eager loading with `fetchpriority="high"`.
  - Below-the-fold images: `loading="lazy"` and `decoding="async"`.
  - Photos below the fold must use `<img>` tags rather than CSS backgrounds so the browser can optimize and lazy-load them.

## Attribution

When using stand-in photography from public repositories, provide a single discreet attribution line at the end of the footer:
`"Photographs via Unsplash and Wikimedia Commons"` linking to a concise credits overlay or modal if necessary. Never create an intrusive multi-line credit wall.
