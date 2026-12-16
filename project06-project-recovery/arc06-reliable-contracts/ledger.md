# Reliable contracts ledger — proposed

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| R01 | Every accepted Arc 04 finding has an implemented or explicitly adopted deferred/upstream disposition | Finding-to-change map and independent review | correctness-grade | Arc 04 and Arc 05 | open | | No unassigned silent omissions |
| R02 | Renderer fixes preserve intended public behavior and cover actual failing cases | Public Lykn regression tests and full checks | correctness-grade | Audit evidence | open | | Policies decided explicitly |
| R03 | Package exports/types/metadata/license/docs agree and consumers work outside the source workspace | Real build/dist, clean consumers and permitted dry-runs | serious | Delivery audit | open | | License choice and upstream generator ownership required |
| R04 | Normal developer/CI commands fail on relevant defects without bypasses | Full entrypoints plus meaningful negative controls | correctness-grade | Build/test audit | open | | Hosted/auth/publication limits explicit |
