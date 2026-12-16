# Stateful applications ledger — proposed

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| S01 | Conditional/keyed updates preserve intended identity and dispose removed work | Browser state/focus/identity and duplicate-key cases | correctness-grade | Real reactive app needs | open | | Public ownership policy explicit |
| S02 | Native form/property/event semantics support useful keyboard-accessible interactions | Real browser input/checked/selection/submit checks | serious | App correctness and accessibility | open | | No broad form framework assumed |
| S03 | Async replacement/unmount cannot commit stale results or hide failures | Deterministic reordered completion, rejection and cancellation checks | correctness-grade | Async lifecycle | open | | Loading/success/error contract explicit |
| S04 | Reusable APIs answer concrete consumer friction with clean packages and measured costs | Project 07 feedback crosswalk, public tests/types and size delta | serious | Great Lykn solution | open | | App/book ownership preserved |
