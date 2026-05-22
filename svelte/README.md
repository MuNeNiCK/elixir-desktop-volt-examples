# Svelte + Volt + elixir-desktop

Phoenix app rendered in a native window via `elixir-desktop`, with `Volt` providing the frontend toolchain. **No Node.js needed at development time** — `.svelte` files are compiled by Volt's Svelte plugin via Rust NIFs.

Svelte 5 runes (`$state`, `$derived`, `$props`) are used throughout.

## Run

```sh
mix setup
mix run --no-halt
```

A native window opens at `http://127.0.0.1:4000`. The same URL is reachable in a browser for debugging.

## Why this matters

Svelte's compiler is fundamental to the framework: a `.svelte` file looks like HTML, but the compiler generates *imperative DOM update code* that runs without a virtual DOM. To use Svelte in conventional Phoenix you need:
- esbuild + `esbuild-svelte` plugin (Node.js)
- or Vite + `@sveltejs/vite-plugin-svelte` (Node.js)
- The `svelte` npm package itself contains the compiler, written in JavaScript

Volt's Svelte plugin (`Volt.Plugin.Svelte` — enabled by default) replaces this with a Rust NIF that performs the same transform. No Node, no `svelte` npm compiler at dev time.

## Configuration

```elixir
# config/config.exs
config :volt,
  entry: "assets/js/app.ts",
  target: :es2022,    # Svelte 5 emits ES2022 (private class fields etc.)
  sources: ["**/*.{js,ts,jsx,tsx,svelte}"],
  # Volt.Plugin.Svelte is auto-registered, no opt-in needed
  ...
```

The `@oxc-project/runtime` package provides helper functions for the compiled Svelte output.

## Stack

| Layer | Library |
|---|---|
| Native window | `:desktop` (wxWidgets) |
| HTTP server | Bandit |
| Frontend toolchain | Volt (OXC + LightningCSS + Svelte compiler in Rust) |
| UI framework | Svelte 5 (runes) |
