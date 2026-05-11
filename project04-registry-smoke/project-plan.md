---
project: project04-registry-smoke
status: historical-experiment
depends-on: []
blocks: []
related: ["project01-framework-foundations", "project05-build-output-smoke"]
---

# Registry-pinned downstream smoke test

> Historical reconstruction made 2026-12-16 from `1daaa1edb6a1934c970d6baf6d7102c0fa8685a8`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The only surviving local evidence is source commit `1daaa1edb6a1934c970d6baf6d7102c0fa8685a8` and its diff. No original plan, prompt, arc/slice decomposition, raw test log or acceptance record is reconstructed. This record deliberately stops at project scale.

## Original commit message

```text
smoke: flip to jsr:@lykn/*@0.5.2 registry-pinned imports

For two-pass smoke test against 0.5.2 published packages.
Transient branch; do not merge. See workbench/smoke-test-output-pass2-*.txt
in lang/.worktrees/cdc-dep-ergonomics/ for results.
```

## Changed paths

```text
M	packages/mycl-html/tests/escape_test.lykn
M	packages/mycl-html/tests/render_test.lykn
M	packages/mycl-html/tests/void_elements_test.lykn
M	project.json
```

The original instruction is “Transient branch; do not merge.” The named raw logs live outside this repository and were not inspected. The audit/0.6.0-reaudit branch name points to this same 0.5.2 smoke commit; it is not proof an audit was performed.
