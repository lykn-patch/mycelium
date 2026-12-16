# Server composition and consumer workflow ledger — proposed

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| C01 | Static SSR and explicit interactive roots compose with honest mount/hydration semantics | Server-only consumer and real-browser identity/mismatch tests | correctness-grade | Server-first intent | open | | Props/serialization validation explicit |
| C02 | External subtree replacement has a safe disposal/remount boundary | Browser replacement and post-disposal event/resource checks | serious | Separate htmx integration boundary | open | | No htmx implementation here |
| C03 | Clean consumers use supported Lykn entrypoints with useful types/errors and measured payload | Reproducible consumer/browser/package runs and support matrix | serious | Developer experience | open | | CI/auth/registry limits recorded |
| C04 | Project 07 feedback is dispositioned without claiming its chapter/app acceptance | Requirement-to-feedback map with explicit owners | correctness-grade | Operator ownership clarification | open | | App/book gates stay in Project 07 |
