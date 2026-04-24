# Source commit 5007b09

> Historical reconstruction made 2026-12-16 from `5007b09c6d337d3dcf2d6709afe5111168827ab7`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

Source: `5007b09c6d337d3dcf2d6709afe5111168827ab7`

Author date: `2026-04-24T01:06:26-05:00`

Committer date: `2026-04-24T01:06:26-05:00`

## Original commit message

```text
Add @lykn/mycl and @lykn/mycl-html packages

@lykn/mycl (v0.0.1): placeholder umbrella package exporting VERSION.

@lykn/mycl-html (v0.1.0-alpha.0): server-side Hiccup-to-HTML renderer.
Supports elements with attrs, children, void elements, text escaping,
attribute escaping, and tag/attr name validation. 43 tests across
escape, render, and void-element modules. 5.1 KB raw / 1.3 KB gzipped.

Includes Makefile (build, test, lint, format, publish, push), CI
workflow (with lykn repo checkout workaround for import-macros JSR
resolution bug), and publish workflow for npm + JSR.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
```

## Changed paths

```text
A	.github/workflows/ci.yml
A	.github/workflows/publish.yml
M	.gitignore
A	Makefile
M	README.md
D	packages/mycelium/deno.json
D	packages/mycelium/mod.lykn
A	packages/mycl-html/README.md
A	packages/mycl-html/deno.json
A	packages/mycl-html/jsr.json
A	packages/mycl-html/package.json
A	packages/mycl-html/src/escape.lykn
A	packages/mycl-html/src/mod.lykn
A	packages/mycl-html/src/render.lykn
A	packages/mycl-html/src/void-elements.lykn
A	packages/mycl-html/tests/escape_test.lykn
A	packages/mycl-html/tests/render_test.lykn
A	packages/mycl-html/tests/void_elements_test.lykn
A	packages/mycl/README.md
A	packages/mycl/deno.json
A	packages/mycl/jsr.json
A	packages/mycl/mod.lykn
A	packages/mycl/package.json
M	project.json
D	test/mod_test.lykn
```
