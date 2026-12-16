# Historical planning migration

The deliverable is the conventional orphan `planning` branch/worktree containing
the reconstructed historical records, with the former ODM planning locations
retired from source. It supports historical searches without inventing missing
plans, execution, adoption or acceptance.

| Slice | Scope and destination | Dependencies |
| --- | --- | --- |
| [slice01-historical-reconstruction](slice01-historical-reconstruction/slice-plan.md) | Assess/group/split/move original material, preserve dates and provenance, retire old paths, and record the newly numbered recovery roadmap | Original docs, workbench bytes/mtimes, inspected Git refs/history |

The single migration slice is enough for this coherent documentary change.
No separate research or verification slice is fabricated. The project roadmap
retains this arc because it delivers one of the four requested recovery outcomes.

Historical migration policy: prefer design docs over development docs over
workbench duplicates; preserve original references and text; preserve source
author/committer dates or workbench mtime; identify reconstruction as occurring
on 2026-12-16. Git timestamps have second precision. Original nanosecond mtimes
and exact split extents are retained in the manifest. Split studies retain
explicit phase boundaries; evidence-poor projects remain minimal.

The sibling ledger tracks composition. Supporting outputs live in the owning
slice's `artifacts/`. Arc implementation is self-checked; independent acceptance
and formal close are not asserted. No new source functionality was integrated.

## Version history

- 2026-12-16: Recorded the completed reconstruction method after historical
  grouping fixed Project 06's index, as Duncan requested. No pre-migration
  cleanup plan was created.
