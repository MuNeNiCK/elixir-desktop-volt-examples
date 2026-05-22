import Config

config :vue_desktop, VueDesktopWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4000],
  cache_static_manifest: "priv/static/cache_manifest.json",
  server: true

config :logger, level: :info
