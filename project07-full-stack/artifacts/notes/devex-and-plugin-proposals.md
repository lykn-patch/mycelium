# Developer experience: fix the floor, then package the repeated work

2026-12-16. These are scoped findings and proposals, not adopted upstream work.
Lykn source inspected: `release/0.6.x`,
`/Users/oubiwann/lab/lykn/lang/.worktrees/0.6.x`, commit
`c12e0da7373079be16b7f06a6cf45687a486242c`. See the preservation manifest for
actual binary hashes. The original and Project06-built binaries both report
0.6.0 but need not resolve native dependencies into the same directory.

## Findings and dispositions

| ID | Observation and evidence | Proposed owner / consequence |
| --- | --- | --- |
| DX01 | `lykn add` writes the exact root import but its `deno info` invocation does not select `project.json`; setting nodeModulesDir there alone failed. Original app's relative deno.json symlink enables discovery. Inspect `crates/lykn-cli/src/add.rs::cache_specifier`. | Lykn CLI. Pass the owning project config consistently; define native-dependency setup/permission behavior. Keep symlink as a documented spike workaround until fixed. |
| DX02 | Root-only dependency addition succeeds for development; `lykn dist` succeeds but generated runtime metadata lacks the Turso mapping and npm dependencies are empty. Relocated output fails importing `@tursodatabase/database`. [Failure log](../spikes/02-full-stack/evidence/relocated-dist.log). `dist.rs` derives npm deps from package imports and only prepares root staged imports for plugin workspaces in this source. | Lykn dependency ownership/staging. Test root and package scopes explicitly; decide whether add selects a package, staging propagates required mappings, or a distinct app-stage command supplies a deploy manifest. This reproduces one configuration, not every possible dist setup. Never hand-edit generated metadata. |
| DX03 | A non-tail guard inside try is diagnosed as an expression requiring else. [Minimal source](../spikes/02-full-stack/evidence/failures/minimal-guard-in-try.lykn), [native-check output](../spikes/02-full-stack/evidence/failures/minimal-guard-in-try.log). | Lykn compiler. Investigate statement/tail classification; preserve rejection and a meaningful behavior test. The PoC factors response validation into a normal helper; this is visible compatibility work, not a claimed fix. |
| DX04 | A typed function ending in `throw` emits `const result = throw error`; Deno rejects generated syntax before execution. [Minimal source](../spikes/02-full-stack/evidence/failures/minimal-tail-throw.lykn), [runtime output](../spikes/02-full-stack/evidence/failures/minimal-tail-throw.log). | Lykn compiler. Correct abrupt-completion/result checking; no repaired generated JS or lying return type. The PoC uses a guard followed by a valid response expression. |
| DX05 | The native compiler warns about names used through member access or transformed forms: e.g. `notes` in page, and `original`/`manifest` in the preservation helper. The code then executes those values. [Preservation log](../preservation-check.log). | Lykn diagnostics, with Project06 audit input. Triage exact source use; do not prefix genuinely used names merely to suppress warnings. Source lint on the app separately reports zero findings. |
| DX06 | `(obj :content-type ...)` intentionally emits contentType. Literal HTTP header spelling needs `new Headers` with string pairs. Some existing book server code uses the misleading object form. | Documentation/Mycelium HTTP helper. This was an authoring correction, not a keyword compiler bug. Teach a tested header recipe or tiny header helper; do not change ordinary keyword semantics. |
| DX07 | Native addon setup is more involved than a pure browser module: local modules, three loader environment names and scoped FFI; runtime config location affects paths. | Lykn doctor/setup experience and optional app adapter. Detect/report the actual native-library location, platform and missing grant; do not silently grant all permissions or run lifecycle scripts. |
| DX08 | Generated plugin provider pins testing to JSR0.5.2 while this host is0.6.0. Create/build/dispatch succeeded, but provider tests were not run and no compatibility acceptance is inferred. | Lykn plugin generator. Verify and update its own release/template test pin; the chapter must not inherit stale scaffold assumptions. |
| DX09 | SSE cleanup via request.signal produced Deno's legacy-abort warning. Stream cancellation alone passes subscriber cleanup without the warning. Initial and final logs are retained. | Example/runtime guidance. Document disposal and cancellation explicitly; the passing test does not establish reconnect/replay or browser behavior. |
| DX10 | The book's current browser deployment page teaches directory input to a single-file compile command; existing chapter fences and imports have known independent drift. | Book owner / language arc16 coordination. New chapter uses supported workspace build/dist and independently verifies its own fences. No claim that existing chapter examples have been validated by this pass. |

## What the plugin experiment proved

The actual commands were `lykn plugin create pipeline-tools`, provider
`lykn build`, consumer `lykn plugin add ../pipeline-tools --dry-run`, add,
`lykn pipeline-tools inspect`, and `lykn pipeline-tools test-command Sofie`.
The provider is unchanged generated source. No npm/Node command or package
publication was needed. Logs are in
`../spikes/02-full-stack/evidence/plugin-*.log`; the final source registration
is in the consumer's `project.json`.

The context identifies the consumer root, invocation cwd and host executable.
Registration previews exact environment/asset grants and uses an already-built
provider. This is sufficient evidence that general-purpose project commands can
be hosted by Lykn. It does not prove a file watcher, server supervisor, browser
runner, migration framework, remote plugin publication or cross-platform setup.

## Proposed command family

Use a cohesive optional plugin, working name **`lykn web`**, after the core
dependency and compiler contracts are fixed. Names are proposals, not commands
currently installed by this spike.

| Command | User-visible value | Required contract |
| --- | --- | --- |
| `lykn web doctor` | Explain runtime/compiler/native-addon versions, dependency/config ownership and exact missing setup | Read-only, no secret values; no repairs without explicit action; actual resolution paths |
| `lykn web new` | Scaffold a useful server/browser app with tested imports, scripts and optional Turso integration | Reuse Lykn scaffolding; no handwritten generated package metadata or mandatory database vendor |
| `lykn web dev` | Build client/server sources, run loopback server, report errors and restart after a successful build | Debounced watching, one build owner, process shutdown, no stale output presented as success; explicit run/read/write/net/FFI grants |
| `lykn web check` | Execute syntax, lint and behavior checks through the host CLI | Preserve actual counts/statuses; browser coverage distinguished from server tests |
| `lykn web stage` | Produce a relocatable app with separate browser graph and server runtime dependencies | Compiler-owned staging, locked dependencies, declared assets, clean-room replay; fix DX02 rather than copying dev output blindly |
| `lykn db status` / `lykn db migrate` | Show schema version and apply explicitly selected migrations | Storage-adapter interface, transaction/locking semantics, backup/recovery and failure evidence; never default to destructive reset |

Start with doctor and one app template. Add dev/stage/migration commands only
when their underlying behavior is accepted. A plugin may orchestrate supported
Lykn commands; it must not become a second compiler, import resolver or hidden
permission bypass. Provider v2 capability/advanced-runtime-grant support needs
assessment before promising subprocess/FFI orchestration; our greeting test
exercises only context environment and asset reads.

Database migrations belong to an optional storage adapter/application tool,
not Mycelium's dependency-free reactive core. Likewise authentication providers
and Turso SDK imports must remain outside browser output and the core runtime.

## Follow-up routing

This pass creates local findings, not upstream issues or source repairs.
Project07's first arc coordinates DX01–05 with the Lykn owner and records the
accepted revision. Project06 receives DX05 and renderer/interop requirements.
Chapter39 consumes the supported commands after that reconciliation. Existing
book findings belong in the language repository's established discovery
register when that owner accepts routing; do not create a rival book project.
