## Running It Somewhere Else

The app working in its source checkout is one milestone. A copied deployment
working with the right dependencies, assets and data is another.

We tested that distinction. Lykn staged the current app successfully, but the
relocated output could not resolve the Turso dependency that had been added at
the workspace root. That failure is now a concrete tooling requirement. This
draft therefore does not give a production deployment command that we have not
seen work.

The browser asset is resolved relative to its compiled module, which avoids
depending on the original build-directory spelling. The deployable app still
needs its own runtime dependency graph, lockfile/configuration policy and native
platform compatibility. A native binding tested on macOS ARM64 is not evidence
for a Linux container image or another CPU.

Before a public deployment, select and test the identity/session design,
authorization and CSRF behavior, proxy/TLS settings, secrets, migrations,
graceful shutdown, and backup/restore. Keep source, runtime configuration and
persistent data separate. The deployment/recovery arc owns those checks and
the final runbook.

Our useful result today is smaller and solid: a Lykn program can accept a note,
save it, show it in a page and find it again after reopening the database. The
rest of the project builds outward from that working path, with each new
promise earning its own evidence.
