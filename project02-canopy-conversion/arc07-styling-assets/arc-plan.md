# Canopy conversion: styling assets

> Historical reconstruction made 2026-12-16 from `workbench/canopy-to-mycelium-conversion-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

### 2.8 Styling — Tailwind CSS → Tailwind CSS (unchanged)

**Current state:** Tailwind v4 with custom semantic color tokens (lush, forest, lavender, stone, maple, lilac, horizon, flurry, lake), `@tailwindcss/forms` plugin, `tailwind-merge` for class conflict resolution. Custom CSS classes in `app.css` for form inputs.

**Mycelium target:** Tailwind CSS works with any HTML output. Hiccup renders to HTML. No change needed.

**What changes:**
- The Tailwind CLI build step moves from the npm script to a Mycelium dev/build pipeline step
- `twMerge()` calls in component logic need a lykn equivalent or a compile-time class merging approach
- The `@tailwindcss/vite` plugin is replaced by direct Tailwind CLI invocation (Mycelium uses esbuild, not Vite)

**Effort:** Minimal. Tailwind is framework-agnostic. The color tokens and custom classes port directly.


### Phase 6: Styling & Assets

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| 6.1 | Tailwind build integration | Wire Tailwind CLI into Mycelium build pipeline | — | Small |
| 6.2 | Custom CSS port | Port `app.css` form input classes | — | Small |
| 6.3 | Color token verification | Verify semantic tokens (lush, forest, etc.) render correctly | 6.1 | Small |
| 6.4 | Static assets | Favicon, images, fonts | — | Small |


