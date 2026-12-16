# First reactive UI ledger — proposed

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| U01 | Public constructor, tracking, equality, scheduling/error and disposal contracts are adopted and tested | Reviewed API contract plus graph traces | serious | Arc 05 decisions | open | | Native-cell/eager-value limits explicit |
| U02 | Derivations handle changed dependencies, diamonds, batching and exceptional callbacks correctly | Behavior-level Lykn tests and negative controls | correctness-grade | Reactive correctness | open | | No graph internals mirrored as acceptance |
| U03 | Two real-browser components independently update dynamic DOM from events and dispose all owned work | Browser interaction/identity and post-disposal checks | correctness-grade | First useful increment | open | | A serialized DOM mock is insufficient |
| U04 | Clean consumer, types, examples and measured payload support normal Lykn use | CLI/package/browser smoke, docs and size artifact | serious | Tiny Lykn-native solution | open | | No full Project 07 demo claim |
