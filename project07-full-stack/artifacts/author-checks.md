# Author checks and delivery limits

2026-12-16. Sofie / Codex. These checks attest this chat's research and planning
delivery. They are not independent review or closure of the full-stack project.

## Preservation

The Lykn-only checker compares 22 original/snapshot files and verifies the
relative configuration symlink. It also hashes both actually used Lykn binaries
and the existing Deno runtime. Original app/source/config/lock, six raw logs,
database plus WAL, and available generated JS/config/lock are preserved. Four
unchanged Mycelium modules in the new PoC are compared to their source. No
original declaration file existed; no installed third-party runtime/cache or
nested Git administrative tree is represented as authored project material.

See [manifest](preservation-manifest.json),
[checker](tools/preserve-and-check.lykn), [output](preservation-check.log).

## Executed application checks

- `lykn add npm:@tursodatabase/database@0.8.4`: passed with the documented
  native-module configuration/discovery workaround.
- `lykn fmt -w`: applied to five authored app modules and the two new Lykn
  evidence helpers. The four copied Mycelium modules were not reformatted.
- `lykn check`: all nine app+renderer files pass; source lint reports no findings
  across those nine files and the two helpers. Compiler unused-binding warnings
  observed in other native compile/helper paths remain preserved as DX05.
- Real loopback workflow: initial 33 assertions; extended 35 assertions including
  open-SSE disposal. After source formatting the final 35 pass again. The raw
  final source run is [workflow-validated.log](spikes/02-full-stack/evidence/workflow-validated.log).
- The final database/WAL and compiled browser module are captured beside the
  logs. They are observation bytes, not handwritten deployment artifacts.
- Plugin provider create/build and consumer preview/add/inspect/greeting dispatch
  pass. Generated provider tests and remote plugin publication were not run.
- `lykn dist` succeeds; relocated staged execution fails with an unresolved
  root-only Turso dependency. Generated metadata witnesses and failure output
  are retained; no generated manifest was repaired.
- Minimal guard-in-try check fails, and typed tail-throw produces a generated
  syntax failure. Expected failures are retained as findings, not ignored tests
  or passing checks. First-draft delimiter/receiver mistakes were authoring
  errors, corrected and distinguished in the notes.

All authored application/helper code is Lykn. Project operations use the real
Lykn CLI. Deno's allowed app networking is loopback only; runtime subprocess
launching is denied in the HTTP checks. The execution PATH exposes Lykn/Deno
and OS tools, with no discoverable npm or Node executable. No Node/npm process,
package lifecycle script, Elixir tool, hosted CI, registry publication or remote
deployment was used.

## Documentation and scope

The Lykn [link checker](tools/check-document-links.lykn) verifies local Markdown
link destinations within the project and cited existing files. It does not
validate external URLs, Markdown anchors, prose truth, book rendering or source
acceptance. Its [output](document-links.log) records the actual counts.

Project06's actual live v1.6 audit/vision results were consumed before finalizing
the roadmap:11 diagnosis findings and a separate12-assertion cell-accessor probe,
with proposed library Arcs06–09. The feedback packet is ready for that chat;
receipt and adoption are not asserted. Project06's records and the book/source
worktrees were not edited by this pass. After its owner committed `67c9b97` and
left a clean index, only the Project07 registry row was added to the shared README.

The chapter is a substantive draft under project artifacts, not integrated book
content. The nine-arc roadmap and first arc/ledgers preserve implementation,
real-browser, book-fence/build, packaging/deployment, identity, recovery and
independent/Operator acceptance as explicit future obligations. No fake closing
report, reviewer verdict or issued CC prompt was created.
