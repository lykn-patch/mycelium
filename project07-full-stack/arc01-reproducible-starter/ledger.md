# Reproducible starter composition ledger

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A01 | A clean app resolves native dependency using the owning config and explained scopes | Fresh create/add/run, expected setup failures, exact native bytes | correctness-grade | DX01,DX07 | open | Preserved workaround and passing spikes, attested | Upstream supported path/acceptance pending |
| A02 | Dependencies added in the supported source scope survive staging and relocation | Copy real generated staging outside checkout and run there | correctness-grade | DX02 | open | relocated-dist.log demonstrates current failure | No generated metadata edits permitted |
| A03 | Guard and rethrow constructs compile to valid behavior | Minimal repros plus owning compiler regression tests | serious | DX03–04 | open | failing source/output preserved | Fix/revision not yet assigned |
| A04 | Supported starter is integrated with current docs and exact compatibility floor | Source diff, clean-room recipe, native data/request tests | correctness-grade | First usable starter | open | Original+new artifact apps only | Candidate artifacts are not integration |
| A05 | Accepted slices compose into one supported workflow | Independent fresh-context replay of create/add/check/run/stage and row persistence | correctness-grade | Arc capability | open | | Review and Operator gate remain separate |
