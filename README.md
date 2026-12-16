# mycelium

Server-first web framework for [lykn](https://github.com/oxur/lykn).

Zero runtime dependencies. Hiccup-as-data. Routes-as-ADT. Islands architecture.

## Packages

| Package | Version | Description |
|---------|---------|-------------|
| `@lykn/mycl` | 0.0.2 | Umbrella package (placeholder) |
| `@lykn/mycl-html` | 0.1.1 | Server-side Hiccup-to-HTML renderer |

## Development

Requires Rust 1.97.0 (selected by the Lykn source checkout) and
[Deno](https://deno.land/) v2.x. Mycelium builds its own local
[Lykn 0.6.0](https://github.com/lykn-lang/lykn) CLI and stages the matching
testing macros from the immutable revision recorded in the Makefile.

By default the source checkout is `../lang/.worktrees/0.6.x`. It must be clean
and checked out at the pinned revision (`make -s lykn-revision`). To use another
local checkout or host executable paths, create an ignored `Makefile.local`:

```makefile
LYKN_SOURCE := /path/to/pinned/lykn-checkout
CARGO := /path/to/cargo
DENO := /path/to/deno
```

These are optional overrides; normal PATH discovery works for Cargo and Deno.
Bootstrap builds into Mycelium's `target/toolchain/cargo/`, installs `bin/lykn`,
and stages unmodified test macros under `target/toolchain/testing/`. It does not
write build output into the shared Lykn checkout or install a global CLI.

```sh
make bootstrap   # build the pinned local CLI and stage matching test macros
make build       # workspace output under target/lykn/build/
make test        # build, compile tests, and run the complete suite
make test-html   # standalone HTML tests; builds their prerequisites
make check       # all-source semantic checks, source lint, build and tests
make dist        # CLI staging under target/lykn/dist/; does not publish
make clean       # remove target/lykn/; retain the local toolchain and caches
```

All project operations use `bin/lykn`. Tests import the staged macros through
`testing/mod.lykn` and library code through the package's build-output alias.
This uses the 0.6.0 project-root prefix resolver consistently in native build,
semantic checking and test compilation. No registry Lykn package or sibling
development compiler is needed. The generated Deno lockfile is committed.

CI builds the same pinned source and runs the same Make targets. The manual
Publish workflow uses the CLI's workspace-wide registry operation, defaults to
dry-run, and takes versions from the package configuration. Actual publication
is separate from build/check/staging and does not create release tags.

## License

Apache-2.0
