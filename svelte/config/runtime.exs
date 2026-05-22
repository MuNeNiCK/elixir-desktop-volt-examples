import Config

if config_env() == :prod do
  config :svelte_desktop, SvelteDesktopWeb.Endpoint,
    secret_key_base:
      System.get_env("SECRET_KEY_BASE") ||
        :crypto.strong_rand_bytes(48) |> Base.encode64()
end
