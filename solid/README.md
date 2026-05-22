# Solid + Volt + elixir-desktop

Phoenix app rendered in a native window via `elixir-desktop`, with `Volt` providing the frontend toolchain. **No Node.js needed at development time** — Solid's JSX semantics (reactive DOM updates instead of `createElement`) are produced by Volt's `Volt.Plugin.Solid`, which runs the equivalent of `babel-preset-solid` through a Rust NIF.

## Run

```sh
mix setup
mix run --no-halt
```

A native window opens at `http://127.0.0.1:4000`. The same URL is reachable in a browser for debugging.

## Why this matters

esbuild can compile React JSX out of the box because React JSX is a pure syntactic transform. Solid JSX uses the same syntax but requires a *semantic* transform (the JSX becomes direct DOM operations + signal subscriptions, not virtual-DOM calls). The standard tooling for this is `babel-preset-solid` — a Node.js Babel plugin.

This example uses **zero Node tooling at dev time**. Volt's Solid plugin handles the transform via OXC.

## Configuration

```elixir
# config/config.exs
config :volt,
  entry: "assets/js/app.tsx",
  plugins: [Volt.Plugin.Solid],   # opt-in (unlike Vue/Svelte which are default)
  ...
```

## Stack

| Layer | Library |
|---|---|
| Native window | `:desktop` (wxWidgets) |
| HTTP server | Bandit |
| Frontend toolchain | Volt (OXC + LightningCSS, Rust NIFs) |
| UI framework | Solid 1.9 |
