# ripple-ui

shadcn/ui-style components for [Ripple](https://github.com/trueadm/ripple), distributed as a
[shadcn registry](https://ui.shadcn.com/docs/registry).

Components mirror shadcn/ui's default `new-york` look and use `cva`, Tailwind CSS and
`tailwind-merge`. Every component accepts `className` plus slot-based `classNames` overrides
(Mantine-style), and accessibility attributes modeled on `react-aria`. Components are
self-contained `.tsrx` files (no internal alias imports), because shadcn's import transformer
only rewrites `.ts`/`.tsx` imports.

## Usage

Add the registry to a project's `components.json`:

```json
{
  "registries": {
    "@ripple-ui": "https://raw.githubusercontent.com/efkit-ts/ripple-ui/main/public/r/{name}.json"
  }
}
```

Then install components with the shadcn CLI:

```sh
pnpm dlx shadcn@latest add @ripple-ui/button
```

## Components

| Component | shadcn/ui source | Status |
| --- | --- | --- |
| `button` | Button | available |

Components are added only when an app needs them: `dashpage` is built first, and a shadcn component is mimicked here and imported through the CLI.

## Build the registry

```sh
bun install
bun run registry:build
```

The built items are written to `public/r/<name>.json`.
