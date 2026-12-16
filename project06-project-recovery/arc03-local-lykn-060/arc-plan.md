# Local Lykn 0.6.0 adoption

Status: integrated and self-checked; independent acceptance not claimed.
Version: 1.1. Duncan authorized Arc 03 on 2026-12-16:
use a local Lykn 0.6.0 build, fix macro-alias resolution and make the normal
build/test entrypoints pass their full checks. His subsequent attribution
instruction was applied to source and planning AGENTS.md before further commits.

## Capability and boundary

Build the CLI from the clean local release source at immutable revision
`c12e0da7373079be16b7f06a6cf45687a486242c` (0.6.0), without changing that
checkout. Install the resulting executable in ignored `bin/`, stage its matching
testing macro package under ignored `target/toolchain/`, and route normal Make,
project tasks and CI through that local CLI. Keep generated application output
under `target/lykn/{build,test,dist}`. Retain the existing 43-test behavior.

| Slice | Capability | Dependencies |
| --- | --- | --- |
| [slice01-local-toolchain-entrypoints](slice01-local-toolchain-entrypoints/slice-plan.md) | Pinned local bootstrap, portable macro-prefix resolution and consistent project/CI entrypoints, with real full checks | Arc 02 main ffd935e; attribution governance commit 215dcbc; clean Lykn 0.6.x source c12e0da7; Rust 1.97 and Deno 2.x |

This fixes Mycelium's use of the supported prefix resolver. It does not patch
the general upstream bare-alias resolver. Source inspection found that native
build reads raw project configuration, so a dev overlay alone cannot fix that
build path. Prefix imports (`testing/mod.lykn`) resolve from the project root
and can share a committed, portable `testing/` mapping with the test runner.

The full code audit remains Arc 04. No library algorithm changes, package
version bumps, remote pushes, releases or actual publication are included.
The existing manual publish workflow must also stop installing 0.5.0; align its
CLI setup and exposed operation with the actual 0.6.0 workspace-publish API,
without executing it. That CLI has no per-package/version selector.

## Execution, ownership and checks

Sofie owns the source task branch `codex/local-lykn-060` and planning updates.
Main is the integration home; use fast-forward integration after checks.
Keep the Lykn owner tree and its build outputs read-only: Cargo's target goes
inside Mycelium. Bootstrap verifies the source revision and tracked cleanliness,
uses the source's pinned Rust toolchain and locked Cargo dependencies, and stages
unmodified macro inputs. Developer-specific executable paths may be selected in
ignored `Makefile.local`; do not commit host absolute paths.

Run actual `make bootstrap`, then full `make check` (native semantic checks and
source lint for all authored modules/tests, workspace build, complete suite).
Verify clean-generated-output `make test-html`/project task wiring, `make dist`,
staging contents, missing-tool/failure propagation, and safe cleanup. Preserve
failures and actual counts. CI uses the same immutable source pin and recipes;
local workflow validation is not a claim of hosted CI execution.

Evidence is author-attested until independently checked. Do not create a
fictional contributor prompt/reviewer or silently close independent gates.
Durable evidence belongs in the slice's `artifacts/`.

## Version history

- 2026-12-16 v1.0: Opened after inspecting the actual release source, resolver,
  overlay/build behavior, source-bootstrap requirements and workflow commands.
- 2026-12-16 v1.1: Slice 01 delivered e47f09e to local main. Normal full checks
  pass all eight files and 43 tests, including the formerly blocked native
  build/check paths. Clean-output tests, dist staging and rejection controls
  pass. Matching macros are staged from the same pinned source-built CLI input;
  the owner checkout is unchanged. Workflow/publication boundaries remain
  unexercised externally, and the full code audit remains Arc 04.

## Delivered composition

The single slice's row walk and exact observations are in
`slice01-local-toolchain-entrypoints/artifacts/implementation-report.md` and
its sibling `validation.log`. Real bootstrap plus final-main `make check`
demonstrate the assembled capability; source presence alone is not the evidence.
No per-module workaround or registry Lykn fallback is needed. The general
upstream bare-alias resolver is unchanged; Mycelium now uses its supported
project-root prefix path. Formal independent/Operator acceptance is distinct
from these author checks and has not been fabricated.
