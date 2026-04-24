# @lykn/mycl-html

Server-side Hiccup-to-HTML renderer for [lykn](https://github.com/oxur/lykn).
Part of the [mycelium](https://github.com/oxur/mycelium) web framework.

Zero dependencies. No client-side code. No reactivity. Just Hiccup arrays in,
HTML strings out.

## Status

**v0.1.0-alpha.0** — Minimal viable renderer.

Supported:

- Elements with tag name, optional attributes, optional children
- Text nodes (strings and numbers), HTML-escaped
- Boolean attributes (`true` renders bare name, `false`/`null` omits)
- Void elements (self-closing per HTML Living Standard)
- Nested elements (recursive rendering)
- Flat child sequences (arrays of elements)

Not yet supported:

- Hiccup shorthand (`:tag.class#id`)
- Fragments
- Raw HTML escape hatch
- Client-side rendering or reactivity
- SVG-specific handling

## Installation

```sh
# Deno
deno add @lykn/mycl-html

# npm
npm install @lykn/mycl-html
```

## Usage

Hiccup is represented as lykn arrays. The first element is the tag name
(a keyword like `:div` which compiles to the string `"div"`), optionally
followed by an attributes object, then children.

```lykn
(import "@lykn/mycl-html" (html))

;; Simple element
(html #a(:p "Hello, world."))
;; => "<p>Hello, world.</p>"

;; Attributes
(html #a(:a (obj :href "/about") "About"))
;; => "<a href=\"/about\">About</a>"

;; Nested elements
(html #a(:ul #a(:li "one") #a(:li "two")))
;; => "<ul><li>one</li><li>two</li></ul>"

;; Void elements
(html #a(:br))
;; => "<br>"

;; Boolean attributes
(html #a(:input (obj :type "checkbox" :checked true)))
;; => "<input type=\"checkbox\" checked>"
```

## Security

All text content and attribute values are HTML-escaped. There is no raw HTML
escape hatch in this version.

**Text content escaping:**

| Character | Escape |
|-----------|--------|
| `&` | `&amp;` |
| `<` | `&lt;` |
| `>` | `&gt;` |

**Attribute value escaping:**

| Character | Escape |
|-----------|--------|
| `&` | `&amp;` |
| `<` | `&lt;` |
| `>` | `&gt;` |
| `"` | `&quot;` |
| `'` | `&#39;` |

**Tag and attribute name validation:**

Tag names and attribute names must match `^[a-zA-Z][a-zA-Z0-9-]*$`. Invalid
names throw at render time. This prevents attribute injection via dynamic keys.

## Void Elements

The following elements render as self-closing (`<br>`, not `<br/>`). Passing
children to a void element throws an error.

`area`, `base`, `br`, `col`, `embed`, `hr`, `img`, `input`, `link`, `meta`,
`source`, `track`, `wbr`

## What's Coming

Future versions will add Hiccup shorthand syntax, fragments, a raw HTML escape
hatch, and integration with the broader mycelium framework. Design decisions for
these features will be documented before implementation.

## Links

- [mycelium repository](https://github.com/oxur/mycelium)
- [lykn repository](https://github.com/oxur/lykn)
