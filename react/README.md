# React + Volt + elixir-desktop

Phoenix app rendered in a native window via `elixir-desktop`, with `Volt` providing the frontend toolchain. No Node.js needed at development time.

## Run

```sh
mix setup
mix run --no-halt
```

A native window opens at `http://127.0.0.1:4000`. The same URL is reachable in a browser for debugging.

## What Volt does here

- React JSX → JS transform via OXC (Rust NIF)
- Tailwind CSS via LightningCSS (Rust NIF)
- `import.meta.glob('./pages/*.ts')` resolution
- Dev-time HMR with state preservation

## What elixir-desktop does here

- Embeds the Phoenix endpoint in BEAM
- Opens a native `wxWebView` (WebView2 / WKWebView / WebKitGTK) pointing at the local Phoenix
- Provides `Desktop.Auth` (token-gated access in prod)

## Stack

| Layer | Library |
|---|---|
| Native window | `:desktop` (wxWidgets) |
| HTTP server | Bandit |
| Frontend toolchain | Volt (OXC + LightningCSS, Rust NIFs) |
| UI framework | React 19 |
