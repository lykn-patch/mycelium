# Smoke/stash reconciliation ledger

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| S01 | Fresh remote population and every distinct outstanding source diff are reviewed | Fetch result; refs; commit list and complete four-file diffs | correctness-grade | User Arc 02 request | open | | Orphan planning is not an unmerged source branch |
| S02 | Staged/worktree/untracked stash state is accounted for without losing the stash | Stash parents and tree diffs; content comparisons | correctness-grade | User stash review request | open | | No blind apply/pop/drop |
| S03 | Useful July self-specifier changes are integrated with original attribution | Cherry-pick -x; final four-file diff | correctness-grade | e60af9d / Lykn guide 16 ID-15 | open | | Three test headers and one import-map key |
| S04 | Transient 0.5.2 pins and stale stash config do not regress current main | Parsed configuration and migration-path diff; explicit dispositions | correctness-grade | Reconcile smoke changes / migration preservation | open | | Retain local aliases; no restored ODM |
| S05 | Real build and all existing tests exercise the integrated package imports | Actual local 0.6.0 CLI build/test exits and denominator | serious | Test-import behavior | open | | Historical result alone is insufficient |
| S06 | Changed test syntax/lint and whitespace checks pass without unrelated source edits | CLI check/lint; git diff --check; exact changed paths | correctness-grade | Validation floor | open | | No assertion changes |
| S07 | Checked source is fast-forwarded into local main; original refs/stash remain intact | Merge --ff-only; final source identity and protected refs | correctness-grade | Explicit user integration authority | open | | No remote push or release |
| S08 | Remaining Arc 03/04 work and evidence limits are recorded | Slice/arc reports and Project 06 version history | correctness-grade | No silent drops / truthful evidence | open | | Self-check and independent acceptance remain distinct |
