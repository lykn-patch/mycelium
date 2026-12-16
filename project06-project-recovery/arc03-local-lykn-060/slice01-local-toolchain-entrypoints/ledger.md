# Local toolchain slice ledger

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| S01 | CLI is built locally from the exact clean 0.6.0 source revision with locked dependencies | Real bootstrap, pin/revision markers, binary version/hash | correctness-grade | User local-build requirement | open | | No edits/build outputs in shared owner checkout |
| S02 | Native semantic/build and test compilation resolve the same matching local testing macros | Prefix alias, staged-byte identity and full semantic/build/test runs | serious | Macro-alias blocker | open | | No bare-alias fallback or registry 0.5.x |
| S03 | Normal full check covers all eight source/test files and all 43 tests and passes | make check actual exits and denominators | serious | User full-check requirement | open | | Do not substitute explicit per-module compilation |
| S04 | Build/test/test-html/tasks use the local CLI, correct generated locations and failure propagation | Clean-output test target and real negative controls | correctness-grade | Normal-entrypoint reliability | open | | Missing prerequisites fail clearly |
| S05 | Distribution staging succeeds through the CLI and contains both real package entrypoints/metadata | make dist and actual staged-content inspection | correctness-grade | Existing CI dist gate | open | | No hand-edited generated output |
| S06 | CI/manual workflow build the same pinned source and expose supported CLI operations | Workflow structure, pin wiring and local recipe validation | correctness-grade | Remove obsolete toolchain entrypoints | open | | No hosted CI/publish/tag execution |
| S07 | Local environment and generated artifacts are kept out of committed source; normal workflow is documented | Source diff, ignore checks, README and generated lockfile | correctness-grade | Reproducibility and Lykn guidance | open | | No committed host absolute paths |
| S08 | Attribution, original work and remaining audit/independent gates are preserved | Co-author trailers, refs/stash/owner state and project bubble-up | correctness-grade | User correction and scope | open | | No invented independent acceptance |
