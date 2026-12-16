# Native cell forms and library-owned observation

Question: can a library-owned accessor-backed `.value` object interoperate
with Lykn 0.6.0 `express`, `reset!` and `swap!` without a compiler change?

Hypothesis: native reads/writes reach its getters/setters. Controls: an ordinary
native cell does not reach those hooks, and an eagerly evaluated Hiccup child
does not update when the source cell subsequently changes. No complete reactive
graph is implemented. This is feasibility evidence, not a proposed public API.

## Observed result

All **12 explicit assertions** pass using the actual local Lykn CLI and Deno
2.9.6. Semantic check, source lint and workspace build pass. The read/write
counts establish that native forms reach the library accessors. Plain native
cells remain independent, and eager Hiccup retains a value snapshot.

Therefore a library constructor can preserve familiar mutation/read forms,
but the historical promise that every ordinary `(cell x)` is automatically
reactive is not delivered by this mechanism. It requires an explicit constructor,
opt-in adaptation with a documented identity contract, or separately approved
compiler work. Eager Hiccup still needs explicit dynamic sites or specialization.

## Reproduction

From this directory, put the source-built `mycelium/bin/lykn` and a real Deno
on PATH. Keep `DENO_DIR` and `XDG_CACHE_HOME` inside this directory's ignored
`target/cache/`. Run:

```sh
lykn --version
lykn check packages/probe/mod.lykn
lykn lint packages/probe/mod.lykn
lykn build
lykn run target/lykn/build/cell-interop/mod.js
```

Source-built CLI revision: `c12e0da7373079be16b7f06a6cf45687a486242c`;
SHA-256 `0330f462df5f6cd4a367f386ef3d619158bb2521e019361489291a449571ffe0`.
No third-party imports, network or application permissions are required.
The build directory is named from the package metadata, not the input folder.

`validation.log` preserves an initial wrong generated-output path (exit 1),
the corrected real run, and correction of a handwritten “13 assertions” summary
to the actual 12 unchanged assertions. No failed execution is hidden.

## Limits and threats to validity

One pinned compiler/host/runtime; CDC author checks, no independent acceptance.
Accessor counters test interception, not dependency collection, graph topology,
glitch freedom, batching, reentrancy, disposal, exceptions, cycles, memory,
bundle size, compiler static typing or DOM/browser behavior. Built JS is ignored
and regenerable; no generated file was hand-repaired. No production source,
Lykn owner checkout, shared root output or Project 07 was changed.
