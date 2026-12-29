# ripple-ui

shadcn/ui-style components for [Ripple](https://github.com/trueadm/ripple), distributed as a
[shadcn registry](https://ui.shadcn.com/docs/registry).

Components mirror shadcn/ui's default `new-york` look and use `cva`, Tailwind CSS and
`tailwind-merge`. Every component accepts `className` plus slot-based `classNames` overrides
(Mantine-style), and accessibility attributes modeled on `react-aria`.

## How imports work

shadcn's CLI import transformer parses files with Babel and rewrites `@/lib/utils` to the
consumer's `components.json` `aliases.utils`. Ripple `.tsrx` syntax is not Babel-parseable, so
each component keeps its alias-dependent imports in a sibling `.ts` file (`button.shared.ts`).
The CLI rewrites that file's imports for the consumer's aliases, while `button.tsrx` imports it
with the same-directory `./button.shared` path, which stays valid wherever `aliases.ui` points.

The `cn` helper is a separate `registry:lib` item (`@ripple-ui/utils`) installed at `@lib/utils.lib.ts`.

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
| `utils` | utils (`cn`) | available |

Components are added only when an app needs them: `dashpage` is built first, and a shadcn component is mimicked here and imported through the CLI.

## Build the registry

```sh
bun install
bun run registry:build
```

The built items are written to `public/r/<name>.json`.
