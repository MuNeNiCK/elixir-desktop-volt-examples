# elixir-desktop + Volt examples

Phoenix desktop app examples for Elixir, using framework-based UI assets without a local Node.js toolchain.

This repository combines two Elixir libraries:

- [elixir-desktop](https://github.com/elixir-desktop/desktop) is a library for building desktop applications with Elixir and Phoenix. It starts a Phoenix app inside the BEAM and shows it in a native WebView window.
- [Volt](https://github.com/elixir-volt/volt) is an Elixir asset pipeline. It builds JavaScript, TypeScript, CSS, and framework components using Rust NIFs instead of a local Node.js-based toolchain.

Together, they split the desktop app stack like this:

- `mix run --no-halt` starts a Phoenix endpoint inside the BEAM.
- elixir-desktop opens a native WebView window and points it at that local Phoenix app.
- Phoenix renders the page shell and loads `/assets/js/app.*` and `/assets/css/app.css`.
- Volt builds those assets from files such as `app.tsx`, `.vue`, and `.svelte` components.
- In dev, Volt also serves the assets and provides HMR.

That means each example is still a Phoenix application, including the Elixir server side. The React, Solid, Vue, and Svelte UI assets are built by Volt instead of a local Node.js, npm, Vite, esbuild, Babel, or framework compiler setup.

## Examples

| Framework | Directory | Volt provides |
|---|---|---|
| [React](./react) | `react/` | JSX / TSX, CSS, HMR |
| [Solid](./solid) | `solid/` | Solid JSX, CSS, HMR |
| [Vue](./vue) | `vue/` | `.vue` SFC, CSS, HMR |
| [Svelte](./svelte) | `svelte/` | `.svelte`, CSS, HMR |

## Setup

```sh
cd <framework>
mix setup
```

`mix setup` fetches Elixir dependencies, fetches UI packages through the Elixir-based npm integration, and runs the initial Volt asset build.

## Develop

```sh
mix run --no-halt
```

A native desktop window opens. The same app is also available at `http://127.0.0.1:4000`.

In dev, Volt serves the frontend assets from the Phoenix app and provides HMR for the framework code.

## Build assets

```sh
mix assets.build
```

This is the Node-free asset build step. Volt compiles the framework entrypoint and CSS without a local Node.js/Vite/esbuild/Babel setup.

## Run from scratch

```sh
cd <framework>
mix setup
mix run --no-halt
```

## Requirements

Requirements are defined by the upstream projects:

- elixir-desktop: [Getting your Environment Ready](https://hexdocs.pm/desktop/getting_started.html)
- Volt: [HexDocs](https://hexdocs.pm/volt/)
