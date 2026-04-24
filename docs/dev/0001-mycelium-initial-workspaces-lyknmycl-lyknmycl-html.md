# Mycelium initial workspaces: @lykn/mycl + @lykn/mycl-html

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

## Repository

Create a **new repo**: `oxur/mycelium`.

- Default branch: `main`
- License: Apache-2.0 (matches lykn)
- `README.md` describes the project, links to the lykn book chapter on
  mycelium (once written), and links to `oxur/lykn`.
- `CHANGELOG.md` follows the same structure as `oxur/lykn`.
- Add a `LICENSE`, a `.gitignore` (Deno + Node style), and a `deno.json` at
  the root that declares a Deno workspace with both `packages/mycl` and
  `packages/mycl-html` as members.

**If you determine that a separate repo is blocked by something unknown to
the prompt (e.g., GitHub org permissions), stop and surface the blocker.
Do not fall back to adding this as a subdirectory of `oxur/lykn`.**

## Repo layout

```
mycelium/
├── README.md
├── LICENSE
├── CHANGELOG.md
├── .gitignore
├── deno.json                   ; workspace root
├── .github/workflows/ci.yml
├── .github/workflows/publish.yml
└── packages/
    ├── mycl/                   ; the umbrella package
    │   ├── README.md
    │   ├── CHANGELOG.md
    │   ├── package.json
    │   ├── jsr.json
    │   ├── deno.json
    │   └── mod.lykn            ; source
    └── mycl-html/              ; the Hiccup renderer
        ├── README.md
        ├── CHANGELOG.md
        ├── package.json
        ├── jsr.json
        ├── deno.json
        ├── src/
        │   ├── mod.lykn        ; public entry point
        │   ├── escape.lykn     ; HTML escaping helpers
        │   ├── render.lykn     ; the renderer itself
        │   └── void-elements.lykn  ; the void element set
        └── tests/
            ├── escape_test.lykn
            ├── render_test.lykn
            └── void_elements_test.lykn
```

All source is written in **lykn**, not hand-written JavaScript. Compile to
JS using `lykn build --dist`.

## Task 1: `@lykn/mycl` v0.0.1

### What to write

A `mod.lykn` that exports nothing but a version string:

```lisp
(export :const VERSION "0.0.1")
```

Compiled output goes to `packages/mycl/dist/mod.js` and
`packages/mycl/dist/mod.d.ts`.

### `packages/mycl/package.json`

```json
{
  "name": "@lykn/mycl",
  "version": "0.0.1",
  "description": "Mycelium — lykn's zero-dependency web framework (umbrella package)",
  "type": "module",
  "main": "./dist/mod.js",
  "types": "./dist/mod.d.ts",
  "exports": {
    ".": {
      "types": "./dist/mod.d.ts",
      "import": "./dist/mod.js"
    }
  },
  "files": ["dist", "src", "README.md", "CHANGELOG.md", "LICENSE"],
  "repository": {
    "type": "git",
    "url": "git+https://github.com/oxur/mycelium.git",
    "directory": "packages/mycl"
  },
  "license": "Apache-2.0",
  "author": "Duncan McGreggor",
  "keywords": ["lykn", "lisp", "web", "framework", "mycelium"]
}
```

### `packages/mycl/jsr.json`

```json
{
  "name": "@lykn/mycl",
  "version": "0.0.1",
  "exports": "./dist/mod.js"
}
```

### README for this package

Short (10–20 lines). Explicitly says "this is a placeholder; real content
arrives in v0.1.0." Links to the `oxur/mycelium` repo root and (eventually)
the book chapter on mycelium.

## Task 2: `@lykn/mycl-html` v0.1.0-alpha.0

A minimal server-side Hiccup-to-HTML-string renderer. Zero dependencies.
No client-side code. No reactivity. Just `(html [:article.post [:h1 "Hello"]])`
→ `"<article class=\"post\"><h1>Hello</h1></article>"`.

### Public API

Exactly one public function. No more in this version.

```lisp
(func html ((hiccup :any :returns :string))
  ;; Renders a Hiccup vector to an HTML string.
  ...)
```

Usage:

```lisp
(import ["@lykn/mycl-html" :as h])

(h:html [:p "Hello, world."])
;; => "<p>Hello, world.</p>"
```

### Supported Hiccup subset for v0.1.0-alpha.0

This version supports **ONLY** the following shapes. No shorthand syntax,
no special keys, no fragments. A future design doc will decide those separately — do not preempt that.

| Shape | Meaning |
|---|---|
| `[:tag]` | Element with no attrs, no children: `<tag></tag>` (or self-closing if void) |
| `[:tag child1 child2 ...]` | Element with children but no attrs |
| `[:tag {attrs} child1 child2 ...]` | Element with attrs and optionally children |
| `"string"` as a child | Text node, HTML-escaped |
| A number as a child | Converted to string, HTML-escaped |
| `nil` as a child | Silently dropped |
| A nested vector as a child | Rendered recursively |
| A flat sequence (array) of children | Children flattened one level |

**Attribute values:**

- Strings: rendered as `name="value"` with value HTML-attribute-escaped.
- Numbers: rendered as `name="value"`.
- `true`: rendered as `name` (HTML boolean attribute form).
- `false` or `nil`: attribute is **omitted entirely** (not rendered).
- Any other attribute value type: **error** — throw at render time with a
  clear message. Don't silently coerce.

### HTML escaping rules (SECURITY — get this right)

**Text content escaping** (for text nodes):

- `&` → `&amp;`
- `<` → `&lt;`
- `>` → `&gt;`

**Attribute value escaping** (for attribute values):

- `&` → `&amp;`
- `<` → `&lt;`
- `>` → `&gt;`
- `"` → `&quot;`
- `'` → `&#39;`

(Escape `<` and `>` in attributes too. Some libraries don't. We do. It's
cheap and removes a whole class of parsing-differential risks.)

**Tag names and attribute names**:

- Must match `^[a-zA-Z][a-zA-Z0-9-]*$`.
- Any other input → **error at render time** with a clear message.
- This is a security floor, not a convenience check. Throwing on invalid
  names prevents attribute injection via dynamic keys.

**Do NOT render:**

- `<script>` or `<style>` contents without escaping. The renderer does not
  special-case these. If a user wants unsafe raw HTML, a future
  `mycl-html/raw` escape hatch will add it deliberately. For v0.1.0-alpha.0,
  everything is escaped.

### Void elements

Self-closing in HTML. Full list (from the HTML Living Standard):

```
area, base, br, col, embed, hr, img, input, link, meta, source, track, wbr
```

A void element with children is a **render-time error**:

```lisp
(h:html [:br "text"])  ;; error: void element `br` cannot have children
```

Void elements render as `<name>` (HTML5 style — no trailing slash).
XHTML-style self-closing syntax (`<br/>`) is **not** emitted.

### Examples the tests must cover

```lisp
;; Empty element
(h:html [:div])
;; => "<div></div>"

;; Void element
(h:html [:br])
;; => "<br>"

;; Children
(h:html [:p "Hello, " "world."])
;; => "<p>Hello, world.</p>"

;; Attrs
(h:html [:a {:href "/about"} "About"])
;; => "<a href=\"/about\">About</a>"

;; Nested
(h:html [:ul [:li "one"] [:li "two"]])
;; => "<ul><li>one</li><li>two</li></ul>"

;; Nil children dropped
(h:html [:p "before" nil "after"])
;; => "<p>beforeafter</p>"

;; Boolean attrs
(h:html [:input {:type "checkbox" :checked true}])
;; => "<input type=\"checkbox\" checked>"

;; False/nil attrs omitted
(h:html [:input {:type "checkbox" :checked false}])
;; => "<input type=\"checkbox\">"

;; Number as text
(h:html [:span 42])
;; => "<span>42</span>"

;; Text content escaping
(h:html [:p "<script>alert('xss')</script>"])
;; => "<p>&lt;script&gt;alert('xss')&lt;/script&gt;</p>"

;; Attribute value escaping
(h:html [:a {:href "?q=<script>"} "x"])
;; => "<a href=\"?q=&lt;script&gt;\">x</a>"

;; Ampersand in text
(h:html [:p "Tom & Jerry"])
;; => "<p>Tom &amp; Jerry</p>"

;; Invalid tag name → error
(h:html [(keyword "div><script") "x"])
;; => throws "invalid tag name: \"div><script\""

;; Void element with children → error
(h:html [:br "oops"])
;; => throws "void element `br` cannot have children"
```

### Tests

Write tests in lykn using `@lykn/testing` (the DSL shipped in v0.5.0).
Each of the "examples the tests must cover" above is a separate test case.
Add additional tests for:

- Deeply nested structures (at least 5 levels deep)
- Mixed attrs and children in various orders
- All 13 void elements
- Every escape character in both text and attribute contexts
- An attribute map with 0, 1, and many entries

Target: at least 30 test cases. If you hit 30 and feel you've covered the
cases, stop. This is a small library.

### `packages/mycl-html/package.json`

Analogous to `@lykn/mycl`, with:

```json
{
  "name": "@lykn/mycl-html",
  "version": "0.1.0-alpha.0",
  "description": "Mycelium — server-side Hiccup-to-HTML renderer",
  "repository": {
    "type": "git",
    "url": "git+https://github.com/oxur/mycelium.git",
    "directory": "packages/mycl-html"
  },
  "keywords": ["lykn", "lisp", "web", "framework", "mycelium", "hiccup", "html", "ssr"]
}
```

Include a `peerDependencies` entry declaring compatibility with the lykn
runtime version used during build.

### `packages/mycl-html/README.md`

A real README — roughly 100–200 lines. Sections:

1. What this is (one paragraph)
2. Status (v0.1.0-alpha.0, what's supported, what isn't)
3. Installation (`deno add @lykn/mycl-html` and `npm install @lykn/mycl-html`)
4. Usage (3–5 examples from the test list above)
5. Security notes (escaping rules, invalid tag names throw)
6. What's coming (link to the design doc when it's written)
7. Link to mycelium repo and book

## CI and publishing

### `.github/workflows/ci.yml`

Runs on every push and PR:

1. Install Deno
2. Install lykn (pin the version — use whatever v0.5.x is latest at task time)
3. `lykn check` across both packages
4. `lykn build --dist` for both packages
5. Run lykn tests for `mycl-html`
6. Verify `dist/` artifacts exist for both packages

### `.github/workflows/publish.yml`

Triggered manually (`workflow_dispatch`) with a package selector input
(`mycl` or `mycl-html`) and a version input. Two jobs:

1. **npm publish** using an org-scoped Automation token stored in
   `NPM_TOKEN`. **Important:** the token must be scoped to the whole
   `@lykn` org, not a single package. The failure mode last time was
   a token scoped only to `@lykn/lykn` returning 404 on other packages.
   Document this in a comment at the top of the workflow.
2. **JSR publish** using `deno publish` with `--token ${{ secrets.JSR_TOKEN }}`.

Both jobs run `lykn build --dist` fresh before publishing. Do not rely on
artifacts from the CI workflow.

After publishing, both jobs tag the commit as `mycl-v0.0.1` or
`mycl-html-v0.1.0-alpha.0` respectively.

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
