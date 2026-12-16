## The Browser Joins In

Once the form path works, the browser can add a smoother interaction: intercept
submission, send JSON, show Saving, refresh the list and show Saved. An error
must be visible too. The saved data still belongs to the server and database.

The current [browser entrypoint](../../spikes/02-full-stack/full-stack-spike/packages/full-stack-spike/client.lykn)
uses DOM methods, fetch and EventSource. It creates list items and writes their
textContent; the database binding stays in the server graph. Build the workspace
through Lykn, and serve the resulting module with a JavaScript content type.

A cell is useful explicit mutable state, but storing a derived value once does
not make that value recompute after the cell changes. The current experiment
demonstrates that distinction. Its explicit refresh/render calls are a working
application technique, not an implementation of Mycelium's future signal graph.

The reactive-library version should let us describe the relationship between
notes and their displayed count, then keep that relationship correct as state
changes. It also needs a lifetime: removing the component must remove its
effects, event listeners and outstanding work. A component that keeps working
after it has left the page is a remarkably persistent house guest.

The final version of this section will use Project06's adopted cell/computed/
effect and mounting contract. It must demonstrate keyed list behavior, preserved
input focus, pending/error states, stale-response prevention and cleanup in a
real browser. No guessed API is presented as available today.

Our SSE test proves a committed mutation reaches an existing stream and that
cancellation/disposal releases it. Reconnection, replay, ordering across server
processes and backpressure are further contracts. An eventual htmx integration
belongs to the separate library; Mycelium needs a clear DOM ownership and
mount/dispose boundary for that integration.
