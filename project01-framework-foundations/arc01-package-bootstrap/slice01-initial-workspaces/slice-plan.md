# Initial workspaces

> Historical reconstruction made 2026-12-16 from `docs/dev/0001-mycelium-initial-workspaces-lyknmycl-lyknmycl-html.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The complete historical assignment is `cc-prompt.md`; it is preserved unchanged and is not a new instruction to publish. The implementation evidence is commit 5007b09. Its reported tests and artifact sizes are claims, not newly reproduced results. Historical issue/return status is unknown.

This historical combined assignment is retained as one slice because it was issued together and implemented in one source commit. The following excerpts retain its goal, boundaries, original execution order and definition of done. Source paths and versions remain unchanged.

## Context

We're bootstrapping **mycelium**, the lykn web framework. 0001 establishes
the architecture (server-first + islands, no VDOM, Hiccup-as-data, routes-as-ADT,
≤10 KB runtime budget, zero runtime deps, signed server-function references).

This task ships the **first two packages** under `@lykn/mycl-*`:

1. **`@lykn/mycl`** — v0.0.1 — empty umbrella placeholder. Exists purely to
   plant the name and validate the publish pipeline end-to-end.
2. **`@lykn/mycl-html`** — v0.1.0-alpha.0 — minimal server-side Hiccup renderer.
   Real code, real tests, real users could install it.

Both go to npm (under the `@lykn` org) and JSR (as `@lykn/mycl` and
`@lykn/mycl-html`).

We publish **`mycl` first** because if the org-scoped token bites again (as
it did during the recent `@lykn/lang` / `@lykn/browser` / `@lykn/testing`
publish), we'd rather it bite on an empty package than after a day of real
work on `mycl-html`.


## Execution order

1. Create the repo, workspace, CI workflow skeleton.
2. Write `@lykn/mycl` (empty package). Run CI locally. Commit.
3. Publish `@lykn/mycl@0.0.1` to **npm first**, then JSR. **If npm 404s,
   stop and surface the token issue. Do not retry blindly.**
4. Verify installation: in a scratch directory, `deno add @lykn/mycl` and
   `npm install @lykn/mycl` both pull down the package and `VERSION`
   resolves.
5. Only after the umbrella package publishes cleanly: write
   `@lykn/mycl-html`.
6. Write tests. All tests must pass.
7. Run `lykn build --dist` and verify output is small, readable, zero-dep JS.
   Post the built `dist/mod.js` size in bytes min+gz.
8. Publish `@lykn/mycl-html@0.1.0-alpha.0` to npm and JSR.
9. Verify installation the same way.
10. Open a PR (or push directly to `main` with tags) summarizing both
    publishes. Include:
    - npm links for both packages
    - JSR links for both packages
    - Final `dist/` size for `mycl-html` (min+gz)
    - Any issues encountered with the token or pipeline

## What NOT to do

- **Do not add any Hiccup shorthand** (`:tag.class`, `:tag#id`, `:tag.class#id`).
  Those are decisions for a future design doc, not yours. Keyword keys are bare tag names only.
- **Do not add fragments** (e.g., `[:<> child1 child2]` or similar).
- **Do not add a raw-HTML escape hatch** (e.g., a `raw` marker that bypasses
  escaping). Security-sensitive.
- **Do not add client-side rendering** of any kind. Server-side only.
- **Do not add any reactivity** — no `cell`, no `computed`, no `effect`.
  That's `@lykn/mycl-core`, not `mycl-html`.
- **Do not add a router or server wrapper.**
- **Do not invent attribute-name rewriting** (e.g., camelCase-to-kebab for
  `data-*`). Attribute names are passed through as-is after the validity
  regex check.
- **Do not add SVG-specific handling** beyond what HTML elements already give
  you. If the tag name is valid by the regex, render it.
- **Do not add any runtime dependencies.** Zero. None. If a dependency
  feels tempting, that's a signal to narrow the scope instead.
- **Do not modify anything in `oxur/lykn`.** This is a new repo.
- **Do not write the content of future design docs** in code comments or elsewhere. If a
  design question arises that isn't covered here, stop and surface it.

## Ambiguity policy

If anything in this prompt is ambiguous or conflicts with
the existing lykn toolchain conventions, **stop and ask before proceeding**.
Do not improvise on security-relevant decisions (escaping, validity checks,
void element handling) or publishing decisions (token scope, version strings).

## Definition of done

- Repo `oxur/mycelium` exists and has both packages.
- `@lykn/mycl@0.0.1` is installable from npm and from JSR.
- `@lykn/mycl-html@0.1.0-alpha.0` is installable from npm and from JSR.
- All tests pass locally and in CI.
- `dist/mod.js` for `mycl-html` is reported with a min+gz size.
- CI and publish workflows are in place and documented.
- README for each package is written.
- PR/commit summary posted with links.


## Assignment history

Original issue date/context are unknown. The tracked assignment was committed on 2026-04-24 in d5b946e. A byte-identical workbench copy has a 2026-12-16 mtime; the tracked source takes precedence. No numbered follow-up prompt survives. Supporting historical reports belong to the corrective slice’s `artifacts/`.
