# Chapter 39: Project — A Full-Stack App in Lykn

**Editorial draft, prepared2026-12-16.** Intended destination:
`src/part8/chapter39/` in the existing Lykn Book. This chapter has not been
integrated, built as part of the book or accepted by a reader/reviewer.

The CLI, HTTP server and browser projects have given us the pieces. Now we will
put a browser interface, a server and persistent storage into one application.
The test is pleasingly concrete: save a small observation, stop the program,
start it again, and find the observation still there.

Our project is **Field Notes**. A note can be a bird sighting, a useful chord
progression or the answer to the question we were certain we would remember.
The database is less optimistic about human memory, which is part of its charm.

The baseline uses Lykn, Deno, the current Mycelium HTML renderer and Turso.
The npm registry supplies Turso's binding through Lykn; the developer uses
Lykn commands, with Deno as the runtime. Neither npm nor Node.js is needed as
an executable. A later section will introduce the accepted Mycelium reactive
island once that library contract and its browser tests exist.

## Chapter sections

1. [One application, three responsibilities](1-one-application.md)
2. [A database that remembers](2-persistence.md)
3. [Requests, HTML and forms](3-http-and-forms.md)
4. [The browser joins in](4-browser-and-reactivity.md)
5. [A workflow we can repeat](5-workflow-and-tests.md)
6. [Running it somewhere else](6-running-it-elsewhere.md)

The [integration plan](integration-plan.md) records book navigation, ownership,
fence checks and the remaining technical prerequisites. The complete current
[PoC source and run instructions](../../spikes/02-full-stack/full-stack-spike/README.md)
are the runnable companion. The excerpts in this draft are module-context
explanations; they have not been certified as standalone book fences.
