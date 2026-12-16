# Renderer contracts ledger

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| S01 | All13 void names lower/upper/mixed emit no endtag and reject children with/without attrs; nonvoid spelling preserved | Public Lykn regressions | correctness-grade | LYKN-001 | open | | |
| S02 | LF content survives textarea/pre/listing parsing for0/1/2 LF, split/empty/null/sequence children and casing | Real-browser value/textContent and serializer regressions | correctness-grade | LYKN-002 | open | | Browser proof required |
| S03 | Exact attribute output/error/order/omission semantics with linear accumulation | Tests, generated loop review and bounded scaling | correctness-grade | LYKN-003 | open | | Descriptive timings |
| S04 | Native semantic/lint/format/build/test gates pass with existing43 tests preserved | RealCLI and make check/fullsource fmt | correctness-grade | LYKN-004 | open | | |
