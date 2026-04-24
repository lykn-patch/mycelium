# mycelium

Server-first web framework for [lykn](https://github.com/oxur/lykn).

Zero runtime dependencies. Hiccup-as-data. Routes-as-ADT. Islands architecture.

## Packages

| Package | Version | Description |
|---------|---------|-------------|
| `@lykn/mycl` | 0.0.1 | Umbrella package (placeholder) |
| `@lykn/mycl-html` | 0.1.0 | Server-side Hiccup-to-HTML renderer |

## Development

Requires [lykn](https://github.com/oxur/lykn) v0.5.0+ and
[Deno](https://deno.land/) v2.x.

```sh
make build       # compile .lykn → .js (in-place)
make test        # build + run tests
make check       # lint + build + test
make dist        # stage into dist/ via lykn build --dist
```

## License

Apache-2.0
