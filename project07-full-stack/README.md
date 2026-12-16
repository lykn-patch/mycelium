# Project07 — Full-stack Lykn

Start with the [project plan](project-plan.md) and [ledger](ledger.md).

| Read / run | Purpose |
| --- | --- |
| [Evidence and decisions](artifacts/notes/evidence-and-decisions.md) | Friendly account of what works, what failed and what remains unproven |
| [Original Turso app](artifacts/spikes/01-turso-persistence/app/README.md) | The first persistence winner, preserved unchanged |
| [Full-stack PoC](artifacts/spikes/02-full-stack/full-stack-spike/README.md) | Real HTTP/forms/SSR/Turso/SSE app and35-check workflow |
| [DevX and plugins](artifacts/notes/devex-and-plugin-proposals.md) | Concrete tooling findings, minimal repros, proposed general commands |
| [Mycelium needs and vision](artifacts/notes/mycelium-needs-and-vision.md) | Historical intent versus implementation, required reactive behaviors |
| [Project06 feedback](artifacts/coordination/project06-feedback.md) | A concrete packet for the other chat; receipt is not claimed |
| [Chapter39 draft](artifacts/book/chapter39/README.md) | Teaching material prepared here; not yet integrated into the book |
| [First arc](arc01-reproducible-starter/arc-plan.md) | The next supported starter/tooling increment |
| [Preservation manifest](artifacts/preservation-manifest.json) | Byte comparisons and toolchain hashes |

The Operator explicitly selected project-level `artifacts/` for all preserved
and newly produced evidence. Source/runtime caches remain ignored. No npm or
Node.js executable is needed for the demonstrated commands; Turso's native
binding does use Deno's Node compatibility APIs. Elixir is excluded.

Research execution and author checks are complete for this planning pass.
The project itself remains open for accepted source work, real-browser tests,
book integration, portable deployment and independent/Operator acceptance.
