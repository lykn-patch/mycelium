# Lykn + embedded Turso smoke test

A small Lykn app that creates a SQL table, binds and inserts values, checks the
query result, closes the connection, and reopens the database read-only. A
separate `verify` invocation checks the saved row in a fresh process without
running any schema or seed statements.

All application code is in `packages/turso-smoke/mod.lykn`. Project operations
use Lykn commands. Deno runs the compiled code; no npm CLI, Node.js executable,
handwritten JavaScript, or package installation scripts are used.

## Setup

The app was scaffolded with `lykn new turso-smoke --path workbench`. The scaffold
copies the compiler to `bin/lykn`; Deno must also be available on PATH.

```sh
./bin/lykn add npm:@tursodatabase/database@0.8.4
```

Two configuration details are necessary:

- `project.json` sets `"nodeModulesDir": "auto"` for the native binding.
- The root `deno.json` is a relative symlink to `project.json`. In the tested
  Lykn binary, `lykn add` calls `deno info` without `--config project.json`.
  The symlink lets Deno discover the same configuration automatically. Merely
  setting `nodeModulesDir` in `project.json` did not make `lykn add` succeed.

The root `deno.lock` records the dependency graph and integrity hashes.
Dependencies, generated output, the copied compiler, and database files stay
in ignored directories. No root `package.json` was authored.

## Run

Run from this app's root. After `lykn add`, the runtime checks are offline and
forbid subprocess launching inside Deno. The FFI permission is scoped to the
native dependencies beside Lykn's generated effective config.

```sh
./bin/lykn check packages/turso-smoke/mod.lykn
./bin/lykn lint packages/turso-smoke

./bin/lykn run \
  --no-prompt --cached-only --deny-net --deny-run \
  --allow-read=./target --allow-write=./target \
  --allow-env=NAPI_RS_NATIVE_LIBRARY_PATH,NAPI_RS_ENFORCE_VERSION_CHECK,NAPI_RS_FORCE_WASI \
  --allow-ffi=./target/lykn/node_modules \
  packages/turso-smoke/mod.lykn

./bin/lykn run \
  --no-prompt --cached-only --frozen --deny-net --deny-run --deny-write \
  --allow-read=./target \
  --allow-env=NAPI_RS_NATIVE_LIBRARY_PATH,NAPI_RS_ENFORCE_VERSION_CHECK,NAPI_RS_FORCE_WASI \
  --allow-ffi=./target/lykn/node_modules \
  packages/turso-smoke/mod.lykn -- verify
```

The first runtime invocation also creates a lockfile beside Lykn's generated
effective configuration; subsequent checks use `--frozen` against that lock.

The default database is `target/turso-smoke.db`. Preserve its `-wal` sidecar as
well; this test does not establish that the main file alone contains every
committed change. An optional second script argument selects another path:
`-- smoke target/another.db` or `-- verify target/another.db`.

The write phase upserts the fixed record `{ id: 1, name: "Sofie", answer: 42 }`
in the dedicated `lykn_smoke` table, making the example repeatable. Both query
phases assert the exact row count and all three values. Connections close in
`finally` blocks, including assertion failures.

The verifier uses Turso's `readonly` and `fileMustExist` options. To check the
negative case, repeat the verifier command with
`-- verify target/missing-control.db`: it should exit nonzero without creating
that database.

## Observed results — 2026-12-16

Tested on macOS ARM64 with:

- Lykn 0.6.0, copied by the scaffold from
  `/Users/oubiwann/lab/lykn/lang/.worktrees/0.6.x/bin/lykn`.
- Deno 2.9.6, using the existing runtime at
  `/private/tmp/lykn-music-theory-toolchain-99a09c7f/runtime/deno`.
- `@tursodatabase/database`, `database-common`, and the Darwin ARM64 native
  package at 0.8.4.

The execution PATH was restricted to this app's `bin`, the existing Deno
runtime directory, `/usr/bin`, `/bin`, `/usr/sbin`, and `/sbin`. Neither `npm`
nor `node` was discoverable. `DENO_DIR` was isolated at
`/Users/oubiwann/lab/lykn/mycelium/workbench/turso-smoke-cache`.

| Check | Result |
| --- | --- |
| Add pinned dependency through Lykn | Exit 0; no install scripts needed |
| Lykn syntax and lint | Passed; no lint findings |
| Create table, bind values, insert, query | Passed |
| Close and reopen read-only in the same process | Passed |
| Read the saved row in a fresh Lykn invocation | Passed |
| Verify an absent database | Expected exit 1; database was not created |

Successful output includes:

```text
PASS create, insert and query: [ { id: 1, name: "Sofie", answer: 42 } ]
PASS reopen existing database read-only: [ { id: 1, name: "Sofie", answer: 42 } ]
PASS smoke
```

The fresh invocation independently prints `PASS verify`. Command output is
preserved under `target/`: `add.log`, `check.log`, `lint.log`, `smoke.log`,
`verify.log`, and `missing-control.log`.

Turso's binding uses Node-compatible APIs and a native Node-API addon inside
Deno. This demonstrates a workflow without npm or Node.js executables; it
does not demonstrate a binding free of Node compatibility APIs. Other OS/CPU
combinations and production concurrency/recovery were not tested.

## License

Apache-2.0
