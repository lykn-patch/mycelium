# Full-surface audit — CDC close

2026-12-16. Source unchanged at `e47f09e12cfde87594ed41c98645cc7bd3d8248a`.
Assignment commit: planning `9dd97c4a5ec6ee7668a02826f83195093236b828`.
Close packet commit: the planning commit adding this report (self-reference
resolved by Git history). No source commit, repair or registry publication.

Fresh CC produced the complete diagnosis. CDC reviewed originals, independently
reproduced significant public behavior/format failures, inspected actual package
artifacts and generator source, and accepted all 11 findings for follow-up.
Full details, commands, dispositions and limits are in
[cdc-reconciliation.md](artifacts/cdc-reconciliation.md).

| Row | CDC verification and final disposition |
| --- | --- |
| S01 | **done, reproduced/reconciled**: 22-file blob inventory matches current source; full population/scales map and exclusions reviewed. |
| S02 | **done, reproduced/reconciled**: complete CC guideline/source assessment reviewed; material public behaviors independently rerun; parser consequence source-checked, not browser-tested. |
| S03 | **done, reproduced/reconciled**: complete delivery audit/logs and current artifacts/generator/workflows inspected; real CC checks/dry-runs and explicit limits retained. |
| S04 | **done, reconciled**: all 11 IDs, severity, source locations, triggers, consequences, ownership and discriminating checks inspected; no orphan findings. |
| S05 | **done, reconciled**: clean checks, modernization ordering, compatibility and all question/finding dispositions retained. |
| S06 | **done, reproduced**: separate actual CDC review, real CLI reruns, source/generator inspection and disagreement resolution recorded. |
| S07 | **done, reproduced/reconciled**: source/index/lock/stash preserved; originals verified 40/40; Arc 05 explicitly consumes findings; Project 07/htmx boundaries intact. |

Artifact inventory: 40 frozen CC payload files named exactly by
`artifacts/SHA256SUMS.txt`, plus that original manifest and CDC's
`cdc-reconciliation.md`, `cdc-validation.log`, `cdc-original-integrity.log`.
The original five date-prefixed report/log files are directly discoverable
through `artifacts/2026.12.16-audit-index.md`; supporting captures/probes remain
byte-identical. Planning changes: this closing report, slice/arc ledgers and
plans, project roadmap/ledger, planning README and the explicitly listed
artifacts; concurrent Arc 05 and proposed Arc 06–09 plans are CDC-owned planning
additions in the same packet. Project 07 is excluded from the commit.

What worked: separate original CC returns and CDC reconciliation; real public
entry and registry-specific artifact checks exposed defects despite 43 passing
tests; immutable source identities and one generated-output owner prevented
concurrent test/output interference. All seven opening rows retained; no scope
softening, generated-output repair, additional permissions or fabricated review.

Bubble-up: Arc 04's full audit outcome is delivered and CDC-reviewed. Six Medium
and five Low findings remain unfixed; license intent requires Duncan's decision,
several package defects require owning Lykn changes, and browser/type/install/
auth/hosted checks remain bounded proof routes. This closes the diagnosis slice,
not those repairs, Arc 05 adoption or the overall recovery project.
