# What we know, what we learned, and what remains open

2026-12-16; author-attested research and experiments. Start with the runnable
source and raw logs, not a framework feature list.

## The useful result

We can already write a small full-stack application in Lykn: Deno accepts HTTP,
Mycelium renders Hiccup on the server, Turso stores records, and separately
compiled Lykn supplies browser interaction. Native forms can save without
browser JavaScript. A JSON action can notify an open SSE connection. None of
that requires a user-managed npm install or a Node.js executable.

That establishes a practical foundation. It does not establish automatic
fine-grained reactivity, browser correctness, authenticated production use,
portable deployment or a finished Mycelium framework.

## Preserved original experiment

The original app remains byte-for-byte under
[01-turso-persistence](../spikes/01-turso-persistence/app/README.md). Its logs,
generated JavaScript/effective configuration and database **plus WAL** were
copied separately. The [manifest](../preservation-manifest.json) and
[Lykn preservation checker](../tools/preserve-and-check.lykn) compare 22 files:
18 original experiment files and four unchanged Mycelium source modules.
The configuration symlink is checked separately. Runtime/compiler hashes are
recorded rather than copying installed runtimes or caches into Git.

An attempted copy of `mod.d.ts` found that no such file existed in the original
build. No declaration file was fabricated. Original experiment notes and raw
successful/negative-control logs are preserved unchanged. Earlier shell/PATH,
DNS and native-addon setup failures that had no durable raw log are summarized
from this conversation below; these summaries are not purported raw exports.

## Chronology and decisions

- Duncan's community request motivated full-stack guidance. His constraints
  exclude npm/Node executables and Elixir; Deno, Rust and LFE are allowed.
  Later clarification permits consuming npm-registry packages through Lykn.
- Options considered: Lykn/Deno throughout; Lykn with Rust or LFE services;
  direct authenticated data APIs. PostgreSQL/native driver, PostgREST, Turso,
  CouchDB and SurrealDB were shortlisted. Mnesia fits an LFE backend; Cozo and
  embedded Rust KV stores are additional specialized options. Gleam's AaronDB
  was an exploratory local Datalog candidate, not a selected production store.
- Turso naming needs care: the Rust rewrite and the older C/SQLite-derived
  libSQL with Rust server components are distinct. This experiment selects
  the **embedded Rust engine through @tursodatabase/database 0.8.4**.
- The initial shell had neither Lykn nor Deno on PATH. Existing local binaries
  were located and reused. Project operations then ran through real Lykn
  commands with an explicit PATH that exposed neither `npm` nor `node`.
- The initial sandbox blocked registry DNS; an authorized retry fetched the
  package. That is environment evidence, not an application defect.
- `lykn add` resolved and pinned Turso but initially failed to cache it:
  `nodeModulesDir: auto` in `project.json` was not discovered by its raw
  `deno info` child. A `deno.json -> project.json` symlink made configuration
  discovery work. Preserve this as friction to fix, not the final onboarding UX.
- The original binary's effective runtime config placed native packages under
  `target/lykn/node_modules`. The newer Project06-built binary used the root
  `node_modules` for the new app. Scoped FFI grants must match actual resolution;
  the version label 0.6.0 alone is insufficient provenance. Both binaries are
  hashed in the manifest.
- The first persistence app passed insertion/query, read-only reopen and a
  separate-process verify; a missing-file verifier failed without seeding data.
- Duncan selected Turso and requested Project07. The original and new research
  are preserved here; Mycelium's shared source and Project06 records were not
  edited by this pass.

Earlier primary references, preserved for context rather than fresh adoption:
[Turso engine](https://github.com/tursodatabase/turso),
[Turso JS bindings](https://github.com/tursodatabase/turso/tree/main/bindings/javascript),
[Deno native-addon support](https://docs.deno.com/runtime/fundamentals/node/#use-packages-with-native-addons),
[PostgREST](https://docs.postgrest.org/en/stable/),
[Mnesia](https://www.erlang.org/doc/apps/mnesia/mnesia_overview.html),
[CouchDB](https://docs.couchdb.org/en/stable/intro/overview.html),
[AaronDB 4.2.0 limits](https://hex.pm/packages/aarondb/4.2.0/files/README.md).

## New bounded evidence

| Question | Observed result | Evidence / decision |
| --- | --- | --- |
| Can Lykn compose actual HTTP, SSR and Turso? | Yes, real loopback requests and exact response/data assertions | [Final 35-check log](../spikes/02-full-stack/evidence/workflow-disposal.log) |
| Can stored data survive a schema change? | Version 1 data survives version 2 adding `done`; repeated migrations do not repeat ALTER | Same log; example migration mechanism, not a general migration framework |
| Does an explicit transaction roll back earlier writes on failure? | Duplicate key causes rollback and removes the preceding insert | Same log; five concurrent writes also preserved all expected rows |
| Can forms work before JS enhancement? | HTTP form POST returns303 and saves; JSON returns201 | Same log; real browser form interaction still unverified |
| Can Mycelium's current renderer safely emit this saved text? | Markup-shaped title is escaped in the actual page response | Same log; dynamic attrs/URLs and whole-app security are separate contracts |
| Do compiler-owned browser assets stay separate? | The served built client has DOM code and no Turso or Deno imports | Same log; no bundler or browser execution claim |
| Can a committed mutation push an event? | Live SSE receives a note; cancellation removes subscriber | Same log; no replay/reconnection/backpressure/exactly-once claim |
| Are ordinary cells automatically reactive? | Existing eager derived value stays unchanged after reset | Control in same log; accessor-backed library-cell interop belongs to Project06 |
| Can plugins be created, registered and dispatched locally? | Yes, generated provider builds and consumer invokes inspect/greeting | `plugin-*.log` alongside workflow evidence |
| Does staging prove portable deployment? | No: `lykn dist` succeeds, relocated app fails resolving root-only Turso alias | [Relocated failure](../spikes/02-full-stack/evidence/relocated-dist.log); owned tooling follow-up |

The HTTP execution initially hit the sandbox's loopback-listen restriction; the
authorized loopback-only rerun passed. The initial SSE cleanup triggered a Deno
legacy-abort warning. The final version uses stream cancellation and passes
without suppressing the warning or enabling an unstable behavior flag. Attempts
and their actual output remain distinct files.

The initial passing run had 33 checks. The final 35-check run adds two explicit
assertions that application disposal ends an SSE response that is still open
and releases the remaining subscription. This is a purposeful extension of the
lifetime check; the earlier observations were not overwritten.

## Boundaries worth retaining

- Two authoring/compiler issues have minimal repros; see the DevX note.
- Several first drafts used the wrong parenthesized-method syntax; Lykn's
  diagnostic explained the proper binding/threading form. These were authoring
  errors, not evidence of a compiler defect.
- `(obj :content-type ...)` camel-cases the key by documented language design.
  We corrected our header construction to native `Headers` with literal string
  pairs. This deserves an approachable recipe, not a compiler-bug claim.
- No installed headless browser was found in the bounded local check. The
  client is compiled/served evidence only. No fake DOM or mocked fetch is being
  counted as browser execution.
- The app has no user authentication, authorization model, replayable SSE,
  distributed writes, production supervision, browser benchmark or recovery
  test after process/host failure. Each has explicit future scope in the plan.

## Current recommendation

Keep Turso as the reference app's first database. Use Lykn's platform interop
and the existing renderer for the first usable end-to-end increment. Improve
dependency/permission/deployment ergonomics in their owning tooling. Add
Mycelium reactivity through a small accepted public contract and prove it in a
real browser. Generalize only behavior repeated by the reference app and an
independent second consumer.
