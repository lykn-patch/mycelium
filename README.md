# mycelium

Server-first web framework for [lykn](https://github.com/oxur/lykn).

Zero runtime dependencies. Hiccup-as-data. Routes-as-ADT. Islands architecture.

## Packages

| Package | Version | Description |
|---------|---------|-------------|
| `@lykn/mycl` | 0.0.1 | Umbrella package (placeholder) |
| `@lykn/mycl-html` | 0.1.0-alpha.0 | Server-side Hiccup-to-HTML renderer |

## Development

Requires [lykn](https://github.com/oxur/lykn) v0.5.0+ and
[Deno](https://deno.land/) v2.x.

```sh
# Compile source
lykn compile packages/mycl-html/src/escape.lykn -o packages/mycl-html/src/escape.js
lykn compile packages/mycl-html/src/void-elements.lykn -o packages/mycl-html/src/void-elements.js
lykn compile packages/mycl-html/src/render.lykn -o packages/mycl-html/src/render.js
lykn compile packages/mycl-html/src/mod.lykn -o packages/mycl-html/src/mod.js
lykn compile packages/mycl/mod.lykn -o packages/mycl/mod.js

# Run tests
lykn test packages/mycl-html/tests/
```

## License

Apache-2.0
