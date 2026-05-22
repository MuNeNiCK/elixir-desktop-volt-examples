defmodule SvelteDesktopWeb.Endpoint do
  use Desktop.Endpoint, otp_app: :svelte_desktop

  @session_options [
    store: :cookie,
    key: "_svelte_desktop_key",
    signing_salt: "volt-desktop",
    same_site: "Lax"
  ]

  socket "/live", Phoenix.LiveView.Socket,
    websocket: [connect_info: [session: @session_options]],
    longpoll: [connect_info: [session: @session_options]]

  plug Plug.Static,
    at: "/",
    from: :svelte_desktop,
    gzip: not code_reloading?,
    only: SvelteDesktopWeb.static_paths(),
    raise_on_missing_only: code_reloading?

  if code_reloading? do
    socket "/phoenix/live_reload/socket", Phoenix.LiveReloader.Socket
    plug Phoenix.LiveReloader
    plug Phoenix.CodeReloader
    plug Volt.DevServer, root: "assets"
  end

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug Plug.Session, @session_options

  if not code_reloading? do
    plug Desktop.Auth
  end

  plug SvelteDesktopWeb.Router
end
