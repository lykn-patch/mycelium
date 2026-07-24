---
project: project05-build-output-smoke
status: historical-experiment
depends-on: []
blocks: []
related: ["project01-framework-foundations", "project04-registry-smoke"]
---

# Build-output self-specifier smoke test

> Historical reconstruction made 2026-12-16 from `e60af9dfef679e9aa83fdcd140a3b283ffa04112`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The only surviving local evidence is source commit `e60af9dfef679e9aa83fdcd140a3b283ffa04112` and its diff. No original plan, prompt, arc/slice decomposition, raw test log or acceptance record is reconstructed. This record deliberately stops at project scale.

## Original commit message

```text
tests: import package by self-specifier (mycl-html/…), not relative source path

N1 fix by convention: the compiled test lands under target/lykn/test/… so a
relative ../render.js dangles (resolves next to the compiled test, not the
built package). Import via the self-package import-map key
"mycl-html/": "./target/lykn/build/mycl-html/" instead, which resolves to the
built output. lykn test: 43 passed / 0 failed (was Module-not-found red).

(scratch branch for lang arc06/slice05 acceptance — not main)
```

## Changed paths

```text
M	packages/mycl-html/tests/escape_test.lykn
M	packages/mycl-html/tests/render_test.lykn
M	packages/mycl-html/tests/void_elements_test.lykn
M	project.json
```

The reported 43 passed / 0 failed result is commit-message attestation, not an independent rerun. The commit descends from 1daaa1e and inherits its registry pins. Its “scratch branch” warning and the lang arc06/slice05 reference are retained without assuming that lang slice is a Mycelium slice.
