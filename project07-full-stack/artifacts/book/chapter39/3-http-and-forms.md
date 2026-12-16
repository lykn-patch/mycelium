## Requests, HTML and Forms

The server accepts a request and produces a response. That modest interface is
enough to connect the browser and database. Deno provides it directly, and the
handler remains an ordinary Lykn function that we can exercise independently.

The companion offers these paths:

| Request | Result |
| --- | --- |
| GET `/` | HTML containing saved notes and a native form |
| POST `/notes` | Validate form input, save it, redirect to the page |
| GET `/api/notes` | Saved notes as JSON |
| POST `/api/notes` | Validate JSON, save it, return201 plus the note |
| GET `/assets/client.js` | The separately compiled browser module |
| GET `/events` | A live stream of mutation notifications |

A native form can submit before the browser module runs. After the server has
saved the note, a303 redirect sends the browser to the page again. The JSON
action performs the same storage operation for an enhanced interaction.

Validation belongs at this boundary. The app bounds request-body reads, rejects
malformed JSON, checks the title's type and length, and rejects a supplied
cross-origin mutation origin. These are deliberately tested behaviors. They do
not amount to a complete session, CSRF or authorization design.

HTTP headers need literal names. Lykn's object keywords become camelCase, so
use the Web Platform's Headers constructor when the key contains a hyphen:

```lisp
(bind headers
  (new Headers #a(#a("content-type" "text/html; charset=utf-8"))))
```

Mycelium's Hiccup renderer escapes note text when it emits HTML. Our test saves
a title containing script markup and checks the actual response. On the browser
side, assigning textContent preserves the same distinction between text and
markup. Dynamic attributes, URL schemes and raw HTML require separate rules.
