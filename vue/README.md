# Vue + Volt + elixir-desktop

Phoenix app rendered in a native window via `elixir-desktop`, with `Volt` providing the frontend toolchain. **No Node.js needed at development time** — Vue Single-File Components (`.vue` with `<template>`, `<script setup>`, `<style>`) are compiled by `Vize`, a Rust port of `@vue/compiler-sfc`.

## Run

```sh
mix setup
mix run --no-halt
```

A native window opens at `http://127.0.0.1:4000`. The same URL is reachable in a browser for debugging.

## Why this matters

In conventional Phoenix + esbuild, `.vue` Single-File Components are not directly compilable. You need:
- `esbuild-plugin-vue3` (or Vite) which internally calls `@vue/compiler-sfc`
- This compiler is a **Node.js module**
- → Vue development on Phoenix has historically required Node + npm on the dev machine

Volt's Vue plugin (`Volt.Plugin.Vue` — enabled by default) uses the [Vize](https://hex.pm/packages/vize) hex package, which exposes `Vize.compile_sfc/2` via **Rust NIFs**. No Node, no `@vue/compiler-sfc`, no JavaScript at the build layer.

This is the cleanest expression of Volt's value proposition: a build pipeline that was previously impossible in pure Elixir, now possible.

## Configuration

```elixir
# config/config.exs
config :volt,
  entry: "assets/js/app.ts",
  sources: ["**/*.{js,ts,jsx,tsx,vue}"],   # include .vue in scan
  # Volt.Plugin.Vue is auto-registered, no opt-in needed
  ...
```

## Stack

| Layer | Library |
|---|---|
| Native window | `:desktop` (wxWidgets) |
| HTTP server | Bandit |
| Frontend toolchain | Volt + Vize (Rust NIFs) |
| UI framework | Vue 3.5 |
