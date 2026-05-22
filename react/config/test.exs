import Config

config :react_desktop, ReactDesktopWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4012],
  secret_key_base:
    "volt-desktop-secret-key-base-0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
  server: false

config :react_desktop, open_window: false

config :logger, level: :warning
