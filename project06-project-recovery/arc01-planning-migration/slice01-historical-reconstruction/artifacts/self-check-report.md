# Historical migration self-check

Date: 2026-12-16. Author: Sofie, the migration author in this chat.
Evidence strength: **attested**. This is a structural self-check report,
not an independent review or a claim of historical implementation acceptance.

Source baseline: `ce1e6437130acc97820f4a588ae78209d9541bb8`.
Source migration: `f9af823eefc9ae9518fd3e4b118ff7323f626fd8` on local `main`.
Historical planning reconstruction: `b0db000` through `1ceef24`, 13 source-dated
commits on orphan `planning`. Current navigation/roadmap/manifest were first
committed in `8707b7911dd1109913a02e65d4fdb2c70533a843` after the historical
grouping. This report and the strengthened verifier are committed afterward.

## Preservation checks

The migration verifier reconstructs all 12 source records byte-for-byte using
the manifest's exact source/target line extents. It requires complete coverage
without overlap, checks original Git blobs, and checks all 38 historical output
hashes and creation author/committer dates. Workbench timestamps are represented
to whole seconds in Git; original nanosecond values remain in the manifest.

The original source population was three tracked Markdown documents, root
`odm.toml`, and eight ignored workbench Markdown files. Two exact duplicates
were coalesced: the workbench initial-publish prompt maps to the tracked dev
prompt, and the workbench architecture body maps to the tracked design body.
The DD-25 precursor's distinct title/date remain in a separate historical file.
All input files have been retired from their original source/workbench homes.

Reproduce from the planning worktree:

```sh
python3 project06-project-recovery/arc01-planning-migration/slice01-historical-reconstruction/artifacts/verify-migration.py
git diff --check
git -C ../.. diff --check ce1e643 HEAD
git -C ../.. worktree list
```

The checks passed during migration and are repeated on the committed final
candidate. Source changes are restricted to `.gitignore`, new `AGENTS.md`, and
deletion of the four migrated tracked inputs. Package code, tests, package and
workspace configuration, Makefile and workflows match the original baseline.
The planning history has no merge base with source. Both worktrees are clean
after commits; `main` is one local commit ahead of `origin/main`. Nothing was
pushed or published.

The protected original branches, remote-tracking branches, tags and stash
retained their revisions, except deliberately advanced local `main`. An initial
broader ref check also included Codex-owned transient checkpoint refs and failed
when those expired. The check was corrected to cover the actual protected user
refs; that check passed. This is not evidence that any user branch was lost.

Generated navigation was checked for all six project entrypoints and the
framework/bootstrap links. Old links inside preserved source text were not
rewritten or required to resolve, as the operator requested.

## Row walk

| Row | Structural delivery and evidence | Acceptance status |
| --- | --- | --- |
| M01 | Orphan `planning` at `.worktrees/planning`; six project plans; canonical names and new navigation | Self-checked; independent acceptance open |
| M02 | All 12 inputs have a source identity, digest, timing evidence and disposition in the manifest | Self-checked; independent acceptance open |
| M03 | Every original byte reconstructs, including the two split studies and coalesced duplicates; source paths inside text preserved | Self-checked; independent acceptance open |
| M04 | All 38 historical files have exact expected content and creation dates; separate source author/committer dates retained | Self-checked; independent acceptance open |
| M05 | Five evidence-grounded historical projects; 16 source-supported arcs; initial prompt and later correction records; unknown status and proposals explicit | Author judgment checked against sources; independent acceptance open |
| M06 | Four tracked old planning/config files removed in f9af823; eight ignored inputs retired after proof; source AGENTS routes to planning | Self-checked; independent acceptance open |
| M07 | Runtime/build/dependency/workflow surface unchanged; protected refs and stash unchanged | Self-checked; independent acceptance open |
| M08 | Historical commits precede Project 06's roadmap commit; four requested outcomes retained as arcs | Self-checked; independent acceptance open |

## Artifacts and composition

`migration-manifest.json` provides the exact source/destination mapping,
provenance, mtime precision, duplicate handling and source-ref snapshot.
`verify-migration.py` checks preservation, dates, orphan history, source scope,
input retirement and protected refs after the originals have been moved.
This report records observations, row accounting and their evidentiary limits.
All three are in the slice's default `artifacts/` home.

The migration delivers the requested historical organization and the newly
numbered recovery roadmap. No original work item was silently discarded.
Canopy/Firebase work-item tables remain arc-level because no reliable historical
slice assignments survive. Original Draft/Decided contradictions, prompt
shorthand contradictions, corrected report narratives and stale summary tables
remain visible. External lang worktree test logs were referenced but not read.

Bubble-up: the next integration arc must inspect the actual outstanding diffs,
including their old do-not-merge/scratch warnings and inherited 0.5.2 pins. The
stash is older configuration evidence, not an instruction to restore ODM.
The later local-0.6.0 and full-audit outcomes remain in the project roadmap.
Neither source integration nor toolchain migration nor the full code audit has
been performed by this slice. No release or registry publication is claimed.

No independent verification, formal arc/project acceptance or historical close
has been invented. The ledgers retain open acceptance rows with this attested
evidence. This does not change the documented structural delivery.
