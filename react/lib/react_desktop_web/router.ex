defmodule ReactDesktopWeb.Router do
  use ReactDesktopWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {ReactDesktopWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", ReactDesktopWeb do
    pipe_through :browser
    live "/", HomeLive
  end
end
