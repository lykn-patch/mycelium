# Integrating Chapter39

## Owning homes

Content destination: the existing book repository
`/Users/oubiwann/lab/cnbb/lykn/src/part8/chapter39/`. The inspected SUMMARY ends
PartVIII with Chapters36–38;39 is available in that snapshot. This is a proposed
number, not a reservation against concurrent book work.

Project07 owns this full-stack chapter/demo effort. The book's existing
AGENTS.md places edition/release coordination in language project02 arc16.
Keep that relationship; do not create another planning tree inside the book.
Recheck the book's branch/worktrees/status before any content integration.

## Editorial and technical work

1. Adopt a supported starter/source home and accepted Lykn dependency/runtime
   contract. Use the exact runnable app as the chapter companion.
2. Coordinate Project06's adopted reactive API and the separate htmx library
   boundary. Complete the real-browser walkthrough before teaching it as proven.
3. Copy/edit this draft in a dedicated book task checkout. Recheck chapter
   numbering, append its sections to SUMMARY and update PartVIII's introduction
   from three projects to four. Keep Chapter38's history while adding a clear
   bridge to the full-stack project; no unrelated chapter rewrite.
4. Follow the current book convention: Lykn code fences use `lisp` through0.6.0.
   Convert module excerpts into explicit contextual examples or complete
   exercises supported by the actual doc-fence harness. Do not assert that the
   draft's contextual snippets have already passed standalone fence execution.
5. Run the release-worktree `lykn test --docs src/part8/chapter39 --fence lisp`
   using the accepted example/dependency configuration, plus app checks, a real
   browser walkthrough, link/navigation checks and the book's normal build.
   Record unsupported dependency/permission needs as tooling findings.
6. Route newly discovered language/tooling/DevX defects to the language owner's
   established discovery register. The whole-book gate has known older failures;
   preserve those independently rather than claiming a new chapter fixed them.

## Acceptance

The chapter is complete when a reader can follow its steps on a clean supported
environment, save/reload data, exercise the browser/server boundary and accepted
reactivity, and reproduce the checks. It must distinguish local demo, staged app
and production deployment. The integrated chapter, app and toolchain revisions
are recorded together. Author checks are separate from independent/Operator
acceptance; no publishing or book deployment is authorized by this draft.
