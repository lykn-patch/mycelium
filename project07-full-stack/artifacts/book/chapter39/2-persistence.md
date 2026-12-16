## A Database That Remembers

First prove the smallest useful thing: open a database, save a row, read it,
close the connection and read it through a new connection. A separate program
invocation is an even better check that the result did not live only in memory.

The [original persistence example](../../spikes/01-turso-persistence/app/packages/turso-smoke/mod.lykn)
does exactly that. It also has a verifier which opens an existing file read-only
and refuses to create or seed a missing database.

The dependency command is:

```sh
lykn add npm:@tursodatabase/database@0.8.4
```

Here `npm:` names the registry. Lykn pins the dependency and asks Deno to fetch
it. Turso's binding loads a native Node-API addon inside Deno, so native module
setup and an explicit FFI permission are part of the tested recipe. The run
instructions explain those scopes; do not replace them with an unexplained
allow-all flag.

Values should travel as query parameters. The application's SQL statement is
fixed, while the title is bound separately:

```lisp
;; Inside a storage function with an open connection and validated title:
(await (db:run "INSERT INTO notes (id, title) VALUES (?, ?)" id title))
```

As the app grows, the shape of its data changes. Our companion applies two tiny
migrations: version1 creates notes, version2 adds a `done` column with a default.
The test writes data at version1, upgrades it and checks that the old note
survived. Reapplying the migration does not repeat the schema change.

It also checks rollback: after one insert in a transaction, a duplicate key
fails the next insert. The rollback must remove the first insert as well.
That is a useful property to test before several writes begin to represent one
user action.

The example migration mechanism is intentionally small. Application upgrades,
multiple server processes, backups and a general migration command need their
own explicit contract. Keep the database's WAL beside its main file when
preserving state; copying one file is not the recovery test performed here.
