# Source commit 31dcb9b

> Historical reconstruction made 2026-12-16 from `31dcb9b00a7a77d78551453b6c61c7dd2ef0001c`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

Source: `31dcb9b00a7a77d78551453b6c61c7dd2ef0001c`

Author date: `2026-04-24T01:14:07-05:00`

Committer date: `2026-04-24T01:14:07-05:00`

## Original commit message

```text
Bump mycl-html to v0.1.0 and handle already-published in Makefile

Drop the alpha prerelease suffix (fixes npm --tag requirement).
Makefile publish-npm and publish-one now detect "already published"
and skip with a warning instead of failing.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
```

## Changed paths

```text
M	Makefile
M	README.md
M	packages/mycl-html/README.md
M	packages/mycl-html/deno.json
M	packages/mycl-html/jsr.json
M	packages/mycl-html/package.json
M	packages/mycl-html/src/mod.lykn
```
