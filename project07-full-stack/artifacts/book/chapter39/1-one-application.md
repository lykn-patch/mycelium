## One Application, Three Responsibilities

The browser looks after interaction: someone types a note and presses Save.
The server decides whether the request is valid and which operation to perform.
The database owns the saved records. Each has a clear job, even when the server
and database happen to run in the same process.

```text
Browser: Lykn DOM and events
        │ HTTP / forms / optional event stream
Server: Lykn on Deno, Mycelium HTML
        │ parameterized queries
Database: embedded Turso
```

We will keep the browser and server entrypoints separate. The browser module
contains no database binding, file access or server secrets. The server serves
that compiled module as an ordinary JavaScript module. The generated JavaScript
is a build product; our application source remains Lykn.

The first useful app needs very little machinery: a page, a form, an action and
a query. Native HTML forms give us an end-to-end path before client enhancement.
We can then make the same page more interactive and test what that addition
actually changes.

The current companion project is laid out this way:

```text
project.json
deno.json -> project.json       # current dependency-discovery workaround
packages/full-stack-spike/
  storage.lykn                 # database and two example migrations
  app.lykn                     # HTTP handler, HTML and events
  client.lykn                  # browser entrypoint
  mod.lykn                     # server entrypoint
  workflow-checks.lykn          # real storage and HTTP checks
  renderer/                    # pinned current Mycelium source
```

The final supported starter should consume the accepted Mycelium package and
handle configuration without the discovery workaround. Those improvements are
tracked in Project07; the book must name the revision where they become true.
