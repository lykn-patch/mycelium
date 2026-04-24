# Source commit 80d3ebd

> Historical reconstruction made 2026-12-16 from `80d3ebd85a187207a408704b866f1fdf570550fc`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

Source: `80d3ebd85a187207a408704b866f1fdf570550fc`

Author date: `2026-04-24T03:13:53-05:00`

Committer date: `2026-04-24T03:14:14-05:00`

## Original commit message

```text
Restructure packages for lykn conventions and bump versions

Move mycl-html source from src/ to package root — lykn build --dist
only stages files from the package root. Remove hand-written
package.json and jsr.json — lykn build --dist generates them.
Simplify Makefile to use lykn build --dist for staging.

Bump mycl to v0.0.2 and mycl-html to v0.1.1.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
```

## Changed paths

```text
M	.github/workflows/ci.yml
M	Makefile
M	README.md
M	packages/mycl-html/deno.json
A	packages/mycl-html/escape.lykn
D	packages/mycl-html/jsr.json
A	packages/mycl-html/mod.lykn
D	packages/mycl-html/package.json
A	packages/mycl-html/render.lykn
D	packages/mycl-html/src/escape.js
D	packages/mycl-html/src/escape.lykn
D	packages/mycl-html/src/mod.js
D	packages/mycl-html/src/mod.lykn
D	packages/mycl-html/src/render.js
D	packages/mycl-html/src/render.lykn
D	packages/mycl-html/src/void-elements.js
D	packages/mycl-html/src/void-elements.lykn
M	packages/mycl-html/tests/escape_test.lykn
M	packages/mycl-html/tests/render_test.lykn
M	packages/mycl-html/tests/void_elements_test.lykn
A	packages/mycl-html/void-elements.lykn
M	packages/mycl/deno.json
D	packages/mycl/jsr.json
D	packages/mycl/mod.js
M	packages/mycl/mod.lykn
D	packages/mycl/package.json
```
