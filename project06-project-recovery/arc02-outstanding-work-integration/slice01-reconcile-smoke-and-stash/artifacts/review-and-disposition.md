# Outstanding branches and stash: review and integration

Date: 2026-12-16. Author: Sofie, the integration author in this chat.
Evidence strength: **attested**. This is the complete change review and author
validation record for Arc 02; it is not the full code audit or an independent
acceptance verdict.

Baseline: `f9af823eefc9ae9518fd3e4b118ff7323f626fd8`.
Integrated source: `ffd935e05e451d507826aec6ce8db2ce2ffd4120`.
Task branch: `codex/reconcile-outstanding-work`; fast-forwarded to local `main`.
No remote push, branch deletion, stash removal or publication was performed.

## Branch review

`git fetch --all --tags` completed successfully and found no additional commits.
Origin is the only configured remote; no source tags exist. `origin/HEAD` aliases
`origin/main`. The `planning` branch is an intentional orphan document history,
not an outstanding source branch to merge.

| Ref(s) | Immutable tip | Complete outstanding work | Disposition |
| --- | --- | --- | --- |
| origin/main, origin/HEAD | ce1e6437130acc97820f4a588ae78209d9541bb8 | Already ancestors of the migration baseline | Already integrated; remote unchanged |
| origin/audit/0.6.0-reaudit, origin/smoke/0.5.2-registry-pinned | 1daaa1edb6a1934c970d6baf6d7102c0fa8685a8 | Registry-pin lang/testing aliases and three macro-import headers to 0.5.2; JSON formatting | Intentionally superseded. Preserve original commit/refs and Project 04 evidence; importing the pins would regress the requested local dependency direction. The audit branch name is not evidence of an audit. |
| origin/smoke/0.6-slice05-import-by-specifier, origin/smoke/link-current-testing | e60af9dfef679e9aa83fdcd140a3b283ffa04112 | The May pins above, plus a build-output alias and four runtime import changes across three tests | Preserve the complete useful July delta in ffd935e, with explicit original-commit attribution. Exclude inherited May pins; retain all original refs. |

The complete source population outside the main line is **two distinct commits**
and **four changed files**. Both commit messages, full diffs and all four files
were read, with surrounding workspace/package configuration, runtime modules,
Makefile and CI/publish workflows. External historical lang worktree test logs
were not needed to accept the intent; fresh real tests were run instead.

The old “do not merge” and “scratch branch” warnings were considered. Duncan's
current instruction authorizes reconciliation and local integration. It does
not require restoring experimental pins or presenting scratch acceptance work
as a product release. The original commits remain available for reconstruction.

## Stash review

Stash: `54425c81f3d24b3b3fe7af065e5ddd5755dd32c7` (`stash@{0}`).
Base: `db4d7bd875f221e80ae9b0f5a39b04595c4e4193`.
Index parent: `3acb18b855f4f016918e1663c20b9386e71c1a27`.

The stash has only its base and index parents, so there is no additional
untracked-files payload. Its index and worktree trees have no differences.
The full base-to-index and base-to-worktree changes are the same two additions.

| Stash path | Evidence | Disposition |
| --- | --- | --- |
| .gitignore | Eleven old ignore rules. All are covered by the current rules; current `dist` covers the old root-only `/dist`. Current rules additionally preserve generated-file ignores and the planning-worktree ignore. | No source change needed; do not replace the newer file with the stash snapshot. |
| odm.toml | Blob c47b13188998c6318a55465740a3f9429a308434 is exactly the blob at planning:project01-framework-foundations/legacy-odm-config.toml. | Already preserved by Arc 01. Do not restore the retired planning system. |

The stash itself remains intact at its original object ID. Nothing unique was
discarded and no stash apply/pop/drop was needed.

## Reconciliation and review findings

The final source diff has **six insertions and five deletions**:

- `packages/mycl-html/tests/escape_test.lykn`: import `mycl-html/escape.js`.
- `packages/mycl-html/tests/render_test.lykn`: import `mycl-html/render.js`.
- `packages/mycl-html/tests/void_elements_test.lykn`: import
  `mycl-html/void-elements.js` and `mycl-html/render.js`.
- `project.json`: add `"mycl-html/": "./target/lykn/build/mycl-html/"`.

Original bare `testing` macro headers and the existing local `lang/`, `testing`
and `testing/` entries remain unchanged. The astring entry and every other JSON
value remain unchanged. Whole-file comparisons confirmed the tests equal the
July versions after only reverting their inherited registry macro specifier;
every assertion body is unchanged. No runtime module or public API changed.

This follows the owning Lykn `docs/guides/16-testing.md`, ID-15: generated tests
are under `target/lykn/test/`, while package modules are under
`target/lykn/build/`. Relative source imports cannot bridge those directories;
the import-map key does. The generated test modules retain the package
specifiers and Deno resolves them to real built modules.

The cherry-pick produced adjacent-header/configuration conflicts because July's
parent included May's registry pins. Each conflict was resolved by combining
the original local aliases with July's runtime-import fix. The resulting commit
retains July's author/date and an explicit source-commit trailer, with a current
message explaining the reconciliation and validation limits. No original
branch history was rewritten.

No blocking defect was found in the imported four-file delta. Existing library
warnings, Makefile/CI assumptions and native macro-resolution issues remain
outside that delta and are explicitly recorded below. This limited conclusion
does not certify the whole framework or its publishing/security behavior.

## Validation

The complete observations, failures, exits, exact tool identities and commands
are retained in [validation.log](validation.log).

| Check | Observed result | Interpretation |
| --- | --- | --- |
| Baseline full workspace build, task-owned caches | Exit 1: native macro resolution looks for `packages/mycl-html/tests/../lang/packages/testing/` | Existing relative import-map alias issue; not introduced by the July fix |
| Baseline existing suite after allowed dependency fetch | Three tests compile; exit 1 on module-not-found for generated tests' relative escape.js import | Direct reproduction of the intended fix's failure mode; no tests actually execute |
| Explicit CLI compilation of all five library modules to intended build paths | Exit 0; native unused-binding warnings for TAG-RE, ATTR-RE, render-element and VOID-ELEMENTS | Real current source modules built without changing source or generated code by hand; warnings retained for the full audit |
| Candidate existing suite | 43 passed / 0 failed; 11 escape + 27 render + 5 void-element tests | Complete existing test population exercises the real compiler/import-map/built-module boundary |
| Changed-test source lint | Exit 0, no findings across three files | Source lint passed |
| Changed-test semantic check | Exit 1 on the same native local testing alias | This check did not pass; Arc 03 must resolve it |
| Candidate full workspace build | Exit 1 on the same native local testing alias | Full workspace build did not pass; explicit module compilation is not presented as a passing workspace build |
| Final main existing suite | 43 passed / 0 failed on ffd935e | The integrated source retains the tested behavior |
| Exact-content/scope/whitespace/ref checks | Passed | Only the intended four source paths differ; no assertions, old source refs or stash changed |
| Migration-preservation checks | 12 original records reconstruct exactly; 38 historical output hashes unchanged; old input paths remain retired | Arc 01's documentary result is preserved |

The first sandbox attempts encountered an I/O restriction and dependency-fetch
failure. The repeated observations retain these failures; task-owned caches and
the approved normal dependency fetch allowed checks to reach the actual source
failures above. No fake services, mocked CLIs or substitute renderer were used.

Validation uses the existing local release binary, with its SHA256 recorded in
the log. The owner checkout is clean `release/0.6.x` at c12e0da7. Consumer macro
aliases still refer to sibling `lang/main` (7f7da5ab); this arc does not claim
every dependency has been pinned to the release checkout. Neither owner checkout
was modified. Deno 2.9.6 and task-owned caches were selected only for these runs.

The native resolver source at release/0.6.x c12e0da7,
`crates/lykn-lang/src/expander/pass0.rs` (resolve_specifier, lines 203–206),
re-resolves a local import-map target with the importing source path. The
observed build/check error is consistent with that source-relative target
handling. Arc 03 must choose and validate the appropriate supported local
dependency configuration; no compiler patch is prescribed by this review.

Arc 01's original verifier also guards a source-diff population frozen at the
migration endpoint. Its all-current-source guard is not a post-integration code
acceptance check. The preservation check here reuses the exact frozen fragment
and hash witnesses and separately compares migration paths against f9af823,
without broadening or editing that historical verifier's contract.

## Row walk and remaining acceptance

| Row | Delivery / evidence | Remaining limit |
| --- | --- | --- |
| S01 | Fresh complete ref population, two distinct commits and all four changed files reviewed | Author-attested review |
| S02 | Both stash trees and all parents accounted for; content dispositions complete; stash retained | Author-attested review |
| S03 | Complete useful July delta integrated in ffd935e with source attribution | No independent acceptance claimed |
| S04 | Existing local aliases and migration retained; no experimental pins or ODM restored | No claim that old CI pins have already been modernized |
| S05 | All five library modules compiled; complete 43-test suite passed on candidate and main | Full workspace build still fails on the existing local macro alias; carried to Arc 03 |
| S06 | Source lint clean on all three files; whitespace and exact-scope checks passed | Native semantic check still fails on the existing macro alias; carried to Arc 03 |
| S07 | Reviewed task commit fast-forwarded to main; original refs/stash retained | Local integration only; no push |
| S08 | Toolchain gaps, warnings and evidence strengths retained in project/arc updates | Formal independent slice/arc acceptance remains open |

The ledgers attach this evidence without changing author checks into
independently reproduced acceptance. No fresh-context reviewer or formal arc
close has been fabricated.

## Bubble-up to the arc and project

The requested preservation/integration outcome is delivered in local main.
Every branch/stash change has a disposition; the older registry experiment and
ODM state remain reachable without being reintroduced into the working code.
No intended July fix was dropped and no unrelated source change landed.

Unexpected prerequisites are now concrete: native build/check interpret the
existing relative macro alias incorrectly for these test locations; normal
Makefile/CI entrypoints remain tied to older toolchain/output assumptions; CLI
and Deno are not globally selected in this environment. These belong to the
already planned Arc 03 local-toolchain adoption. Re-entry is that arc's actual
configuration/entrypoint implementation followed by full workspace build,
semantic checks and all 43 tests through normal project commands.

Arc 04 retains the complete code audit, including the observed native warnings
and the actual integrated toolchain/source boundary. No new audit scope or
compiler repair is silently added here. The original full-build/semantic-check
obligations remain unresolved; the passing focused suite does not erase them.

Artifacts produced by this slice are exactly this report and `validation.log`
under the default `artifacts/` home. Plans/ledgers remain at their canonical
levels. The direct user instruction served as the assignment; no prompt was
issued to another contributor.
