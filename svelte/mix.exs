defmodule SvelteDesktop.MixProject do
  use Mix.Project

  def project do
    [
      app: :svelte_desktop,
      version: "0.1.0",
      elixir: "~> 1.15",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      aliases: aliases(),
      deps: deps(),
      compilers: [:phoenix_live_view] ++ Mix.compilers(),
      listeners: [Phoenix.CodeReloader]
    ]
  end

  def application do
    [
      mod: {SvelteDesktop.Application, []},
      extra_applications: [:logger, :runtime_tools, :wx, :observer]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp deps do
    [
      {:phoenix, "~> 1.8.4"},
      {:phoenix_html, "~> 4.1"},
      {:phoenix_live_reload, "~> 1.2", only: :dev},
      {:phoenix_live_view, "~> 1.1.0"},
      {:telemetry_metrics, "~> 1.0"},
      {:telemetry_poller, "~> 1.0"},
      {:jason, "~> 1.2"},
      {:bandit, "~> 1.5"},
      {:desktop, "~> 1.5"},
      {:volt, github: "elixir-volt/volt", ref: "a1dd297"}
    ]
  end

  defp aliases do
    [
      setup: ["deps.get", "npm.install", "assets.build"],
      "assets.build": ["volt.build --tailwind --no-hash --no-minify"],
      "assets.deploy": ["volt.build --tailwind --no-hash", "phx.digest"]
    ]
  end
end
