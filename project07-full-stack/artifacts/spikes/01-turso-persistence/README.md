# Preserved first Turso experiment

`app/` contains the original source, project/package configuration, lockfile,
relative configuration symlink, README and license. `evidence/` contains the
original logs, generated output/config/lock and database plus WAL. These copies
are unchanged; the surrounding notes distinguish old observations from new work.

The project-level [manifest](../../preservation-manifest.json) records SHA256
comparisons against the original ignored workbench app, plus the actual
compiler/runtime hashes. The [Lykn checker](../../tools/preserve-and-check.lykn)
produced [this output](../../preservation-check.log). It compares22 files across
the original experiment and current renderer snapshot, plus the symlink target.

No declaration file existed in the original app build; none was fabricated.
Installed runtimes, third-party native binaries, module caches and nested Git
administration are represented by provenance/lockfiles rather than vendored.
The source app can be replayed using an available compatible Lykn compiler and
Deno. The original README's `./bin/lykn` refers to its ignored scaffold copy.

Treat the database and WAL as one captured state. Do not open or modify these
evidence files in place; make a working copy for any replay.
