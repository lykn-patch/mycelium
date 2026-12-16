# Local toolchain composition ledger

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A01 | Bootstrap and macro inputs identify the same local 0.6.0 source revision | Bootstrap evidence, source pin, binary version and staged macro bytes | correctness-grade | User Arc 03 | open | | Owner checkout remains unchanged |
| A02 | Normal project commands compose into a passing full semantic/lint/build/test flow | Actual make check and clean-output test/dist runs | serious | User full-check requirement / Arc 02 gaps | open | | All authored source and all 43 existing tests |
| A03 | CI and documentation use the same source/build contract with no obsolete 0.5.x entrypoint | Workflow/source inspection and staging checks | correctness-grade | Consistent toolchain adoption | open | | No hosted-run or publication claim |
| A04 | Preservation, attribution and remaining audit/acceptance obligations are accounted for | Source diff, refs/stash, co-author trailers and bubble-up | correctness-grade | User correction and project scope | open | | Author checks remain distinct from independent acceptance |
