defmodule SvelteDesktopWeb.Router do
  use SvelteDesktopWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {SvelteDesktopWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", SvelteDesktopWeb do
    pipe_through :browser
    live "/", HomeLive
  end
end
