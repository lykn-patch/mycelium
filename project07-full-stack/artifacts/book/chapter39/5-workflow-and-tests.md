## A Workflow We Can Repeat

Use Lykn commands for project operations: add, build, check, lint, run and dist.
The [companion README](../../spikes/02-full-stack/full-stack-spike/README.md)
contains the complete tested native permission flags. Keeping that recipe
explicit helps us see which part belongs in better tooling.

The checks should tell a useful story:

- Existing notes survive a schema upgrade and database reopen.
- Invalid requests produce the expected status and add no rows.
- Several simultaneous writes preserve all committed rows.
- The server returns escaped saved text and a usable plain-form response.
- A live subscriber receives a committed mutation and can leave cleanly.
- A still-open event stream closes when the application is disposed.
- The served browser module contains browser code and no database imports.

Those checks run against actual Turso and actual loopback HTTP. The current
final run has35 explicit assertions. A browser automation run is still needed
for form events, DOM updates, focus and island lifetime. A compilation check
cannot answer those questions for us.

We also tried the CLI plugin path. A generated provider builds, registers and
receives the consumer context through `lykn pipeline-tools ...`. That makes
commands such as doctor, dev and stage plausible future conveniences. Their
behavior must still be built and tested; the greeting plugin does not prove a
watcher or process supervisor exists.

The research exposed real compiler and packaging problems. Their minimal
reproductions and raw failures are retained in Project07. The final teaching
recipe must consume accepted fixes or explicitly supported contracts. We should
never make a tool defect disappear solely by changing the explanation.
