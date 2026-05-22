defmodule SvelteDesktop.Application do
  @moduledoc false
  use Application

  @app Mix.Project.config()[:app]

  @impl true
  def start(_type, _args) do
    children = [
      SvelteDesktopWeb.Telemetry,
      {Phoenix.PubSub, name: SvelteDesktop.PubSub},
      SvelteDesktopWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: SvelteDesktop.Supervisor]

    with {:ok, sup} <- Supervisor.start_link(children, opts) do
      maybe_open_window(sup)
      {:ok, sup}
    end
  end

  @impl true
  def config_change(changed, _new, removed) do
    SvelteDesktopWeb.Endpoint.config_change(changed, removed)
    :ok
  end

  defp maybe_open_window(sup) do
    if open_window?() do
      {:ok, _} =
        Supervisor.start_child(
          sup,
          {Desktop.Window,
           [
             app: @app,
             id: SvelteDesktopWindow,
             title: "Svelte + Volt + elixir-desktop",
             size: {1024, 768},
             url: &SvelteDesktopWeb.Endpoint.url/0
           ]}
        )
    end

    :ok
  end

  defp open_window? do
    Application.get_env(:svelte_desktop, :open_window, true)
  end
end
