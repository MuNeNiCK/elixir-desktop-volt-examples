defmodule ReactDesktop.Application do
  @moduledoc false
  use Application

  @app Mix.Project.config()[:app]

  @impl true
  def start(_type, _args) do
    children = [
      ReactDesktopWeb.Telemetry,
      {Phoenix.PubSub, name: ReactDesktop.PubSub},
      ReactDesktopWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: ReactDesktop.Supervisor]

    with {:ok, sup} <- Supervisor.start_link(children, opts) do
      maybe_open_window(sup)
      {:ok, sup}
    end
  end

  @impl true
  def config_change(changed, _new, removed) do
    ReactDesktopWeb.Endpoint.config_change(changed, removed)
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
             id: ReactDesktopWindow,
             title: "React + Volt + elixir-desktop",
             size: {1024, 768},
             url: &ReactDesktopWeb.Endpoint.url/0
           ]}
        )
    end

    :ok
  end

  defp open_window? do
    Application.get_env(:react_desktop, :open_window, true)
  end
end
