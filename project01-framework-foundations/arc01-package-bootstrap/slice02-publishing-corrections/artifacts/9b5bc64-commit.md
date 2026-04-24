# Source commit 9b5bc64

> Historical reconstruction made 2026-12-16 from `9b5bc644aac38ee9d7f4c249058253b1324b4927`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

Source: `9b5bc644aac38ee9d7f4c249058253b1324b4927`

Author date: `2026-04-24T01:25:52-05:00`

Committer date: `2026-04-24T01:25:52-05:00`

## Original commit message

```text
Add compiled JS output and fix JSR publish config

Track compiled .js files (JSR treats gitignored files as excluded
modules). Add license field to both package deno.json files. Add
OTP support and --allow-slow-types to Makefile publish targets.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
```

## Changed paths

```text
M	.gitignore
M	Makefile
M	packages/mycl-html/deno.json
A	packages/mycl-html/src/escape.js
A	packages/mycl-html/src/mod.js
A	packages/mycl-html/src/render.js
A	packages/mycl-html/src/void-elements.js
M	packages/mycl/deno.json
A	packages/mycl/mod.js
```
