# Field Notes: a bounded full-stack Lykn PoC

Lykn sources provide storage/migrations, an actual HTTP handler, server-rendered
Hiccup, a browser module, native forms, JSON actions and live SSE. This is
research source, not an integrated/published starter or a production service.

Use Lykn0.6.0 and Deno2.9.6 on PATH. The exact tested binaries are identified
in the project preservation manifest. The locally scaffolded `bin/lykn` is
ignored; an installed/pinned `lykn` works in its place. No npm or Node.js
executable is used. Registry dependencies are resolved by Deno through Lykn.

## Run the checks

From this directory:

```sh
lykn add npm:@tursodatabase/database@0.8.4
lykn build
lykn check packages/full-stack-spike/*.lykn
lykn lint packages/full-stack-spike
lykn run \
  --no-prompt --cached-only --deny-run \
  --allow-read=./target,./node_modules --allow-write=./target \
  --allow-env=NAPI_RS_NATIVE_LIBRARY_PATH,NAPI_RS_ENFORCE_VERSION_CHECK,NAPI_RS_FORCE_WASI \
  --allow-ffi=./node_modules,./target/lykn/node_modules \
  --allow-net=127.0.0.1 \
  packages/full-stack-spike/workflow-checks.lykn
```

`deno.json` is a relative symlink to `project.json`; the latter enables automatic
local native dependency setup. Both root and effective-config native package
locations are explicitly covered by the FFI grants. The first download requires
registry access; the check itself uses cached modules and loopback networking.

The final run passed **35 assertions**, including schema upgrades/idempotence,
transaction rollback, five concurrent requests without lost rows, validation and
body limits, text escaping, HTML form/JSON writes, client MIME/import separation,
live SSE, client cancellation, application disposal, and persisted rows on reopen.
An ordinary-cell eager-value control demonstrates why a reactive graph is still
needed. Detailed results and distinct attempts are in `../evidence/`.

For a manual browser walkthrough, replace the last line with
`packages/full-stack-spike/mod.lykn` and open `http://127.0.0.1:8080`.
An optional database path and port can follow the entrypoint. SIGTERM disposes
event streams, drains the server and closes the database. Actual OS-signal
delivery and browser interaction have not been automated here; the workflow
does directly test disposal/shutdown and reopen. No installed headless browser
was available, so **compiled/served client source is not browser acceptance**.

## Source map

- `storage.lykn`: two tiny transactional migrations, parameterized inserts and
  queries. This is an example migration mechanism, not a general db framework.
- `app.lykn`: Request/Response handler, bounded body reader, SSR, forms, API,
  SSE subscriptions and disposal. This local app has no user identity model.
- `client.lykn`: browser-only DOM/events/fetch/EventSource. Explicit refresh
  calls are application code; no Mycelium reactive graph is implemented.
- `mod.lykn`: manual server entrypoint.
- `workflow-checks.lykn`: real native storage plus actual loopback HTTP checks;
  no mocked database, HTTP stack or DOM.
- `renderer/`: unchanged source copied from Mycelium e47f09e, with its license.
  It is vendored here to preserve the tested bytes; production should consume
  an accepted package/source dependency rather than fork the renderer.

## Important boundaries

`lykn dist` currently stages successfully, but a copied staging tree fails to
resolve this app's root-only Turso import. The failing relocation test is
retained. No generated metadata was hand-repaired. Source-relative browser
asset lookup is already used, but that does not solve dependency packaging.

The existing generated local `pipeline-tools` plugin registration demonstrates
plugin dispatch only. Rebuild the sibling provider with `lykn build` before
invoking `lykn pipeline-tools inspect` or `lykn pipeline-tools test-command Sofie`.
It is not the proposed future web/dev/database command suite.

Compiler guard/rethrow findings have separate minimal failing source and logs
outside the package. The working app uses explicit validation helpers, with that
compatibility choice recorded in the DevX note. Source lint is clean; native
compiler unused-binding warnings are preserved and routed rather than hidden.

## License

Apache-2.0
