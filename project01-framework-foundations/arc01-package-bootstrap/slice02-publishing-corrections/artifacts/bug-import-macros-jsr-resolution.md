# Bug: `import-macros` cannot resolve `jsr:` or `npm:` specifiers

## Summary

The surface macro expander throws at runtime when `import-macros` receives a
scheme-prefixed specifier (`jsr:`, `npm:`) that Deno's import map resolves to a
non-`file://` URL. The expander requires a local filesystem path to read and
evaluate the macro source, but Deno's module resolver returns a registry URL
that the expander rejects.

## Reproduction

### Minimal test case

```lykn
;; test.lykn — in any project outside the lykn monorepo
(import-macros "jsr:@lykn/testing" (test is-equal))

(test "trivial" (is-equal 1 1))
```

### project.json (or deno.json)

```json
{
    "imports": {
        "testing": "jsr:@lykn/testing@^0.5.0",
        "testing/": "jsr:@lykn/testing@^0.5.0/"
    }
}
```

### Commands that fail

```sh
# Direct jsr: specifier in source
lykn test test.lykn
# => Error: import-macros: resolved jsr:@lykn/testing to non-file URL: jsr:@lykn/testing

# Bare name that maps to jsr: via import map
# (import-macros "testing" (test is-equal))
lykn test test.lykn
# => same error
```

### Exact error

```
error: Uncaught (in promise) Error: import-macros: resolved jsr:@lykn/testing to non-file URL: jsr:@lykn/testing
      throw new Error(`import-macros: resolved ${specifier} to non-file URL: ${resolved}`);
            ^
    at resolveImportMacrosSpecifier (file:///…/packages/lang/expander.js:1036:13)
    at pass0ImportMacros (file:///…/packages/lang/expander.js:1152:26)
    at expand (file:///…/packages/lang/expander.js:1347:22)
    at lykn (file:///…/packages/lang/mod.js:18:18)
```

## Root cause

`resolveImportMacrosSpecifier` in `packages/lang/expander.js` (around line
1036) resolves the specifier through Deno's import map, then checks whether
the result is a `file://` URL. If not, it throws immediately.

The three-tier resolution scheme documented in DD-34 says:

> 1. **Scheme-prefixed** (`jsr:`, `npm:`, `file:`, `https:`) — delegated to
>    Deno's module resolver
> 2. **Bare names** — looked up in the project import map
> 3. **Filesystem paths** (`./`, `../`) — relative to the importing file

Tier 1 and tier 2 (when the import map value is a registry specifier) both
produce non-file URLs. The expander rejects these, so tiers 1 and 2 are
effectively broken for `import-macros` — only tier 3 (filesystem paths) works.

The fundamental issue is that the macro expander needs to **read the macro
source as text** (to parse and evaluate it at compile time), but Deno's
`import()` for `jsr:` / `npm:` specifiers returns an evaluated module, not
source text. The expander can't `Deno.readTextFile()` a registry URL.

## Impact

- **Any project outside the lykn monorepo** cannot use `import-macros` with
  published macro packages (`@lykn/testing`, or any future user-defined macro
  package on JSR/npm).
- The workaround is to point the import map at a **local filesystem copy** of
  the macro package (e.g., `"testing/": "../lang/packages/testing/"`).
- This makes `import-macros` unusable for downstream consumers who install
  `@lykn/testing` via `deno add` or `npm install` — they don't have the source
  `.lykn` files on a known path.

## Workaround used in mycelium

In `project.json`, point the bare name at the sibling lykn checkout:

```json
{
    "imports": {
        "lang/": "../lang/packages/lang/",
        "testing": "../lang/packages/testing/",
        "testing/": "../lang/packages/testing/",
        "astring": "npm:astring@^1.9.0"
    }
}
```

And in test files, use the bare name (not the `jsr:` specifier):

```lykn
(import-macros "testing" (test is-equal is-thrown))
```

This works because the import map resolves `"testing"` to a relative filesystem
path, which produces a `file://` URL that the expander can read.

**This workaround is not viable for published packages or CI.** It requires the
lykn source repo to be checked out as a sibling directory.

## Possible fixes

### Option A: Resolve registry specifiers to the Deno cache

When the resolved URL is `jsr:` or `npm:`, use Deno's `info` API or cache
directory to find the local cached copy of the package. Deno caches all
fetched modules under `$DENO_DIR/deps/` (or the vendor directory). The
expander could:

1. Call `deno info --json <specifier>` to get the local cache path
2. Read the macro entry file from the cached path
3. Proceed with normal macro expansion

### Option B: Fetch and eval the source via `import()`

Instead of reading the source as text and parsing it, dynamically `import()`
the resolved module. The macro entry file would need to export macro
definitions as evaluated functions rather than as source text to be re-parsed.
This would require a change to how macro modules are authored — they'd export
functions rather than s-expression source.

### Option C: Embed macro source in the published package metadata

The published `deno.json` already has `lykn.macroEntry` pointing to the
`.lykn` source file. The build step (`lykn build --dist`) could embed the
macro source text as a string export alongside the compiled JS. The expander
would `import()` the compiled module and read the embedded source string.

### Option D: Ship `.lykn` source files in the published package

Ensure that `lykn publish` includes `.lykn` source files in the published
artifact (both JSR and npm). Then resolve the specifier to the cached/installed
package directory, find the `.lykn` entry file via `lykn.macroEntry`, and read
it. This is essentially what happens today for local paths — it just needs to
work for registry-installed packages too.

**Option D seems most aligned with the current design**, since `lykn build
--dist` for `macro-module` kind packages already stages all `.lykn`/`.lyk`
files into `dist/`.

## Environment

- lykn v0.5.0 (Rust CLI)
- lykn compiler: `packages/lang` JS-based expander
- Deno 2.x
- macOS Darwin 24.6.0

## Related

- DD-34 (import-macros resolution scheme)
- `packages/lang/expander.js` lines ~1030–1060 (`resolveImportMacrosSpecifier`)
- `lykn build --dist` staging logic for `macro-module` kind
