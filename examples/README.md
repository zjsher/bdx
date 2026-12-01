# Examples

## Personas

[`personas/`](./personas/) holds example reviewer voices for `/bdx:persona`. Copy them to `~/.agents/personas/`:

```bash
mkdir -p ~/.agents/personas
cp examples/personas/*.md ~/.agents/personas/
```

- [`linus.md`](./personas/linus.md): code quality, data structures, API design.
- [`dhh.md`](./personas/dhh.md): architecture, over-abstraction, dependency sprawl.

A persona needs `name:` and a `description:` with a "Use when ..." phrase, which `auto` mode matches against. The body is freeform prose.
