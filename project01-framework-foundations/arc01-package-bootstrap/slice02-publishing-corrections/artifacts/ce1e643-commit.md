# Source commit ce1e643

> Historical reconstruction made 2026-12-16 from `ce1e6437130acc97820f4a588ae78209d9541bb8`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

Source: `ce1e6437130acc97820f4a588ae78209d9541bb8`

Author date: `2026-04-24T03:30:45-05:00`

Committer date: `2026-04-24T03:30:45-05:00`

## Original commit message

```text
Use lykn publish and gitignore compiled .js output

Replace raw npm/deno publish calls in Makefile with lykn publish
--jsr and --npm. Gitignore in-place compiled .js since we publish
from dist/ via lykn publish, not from the source tree.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
```

## Changed paths

```text
M	.gitignore
M	Makefile
```
