defmodule EndpointsWeb.Router do
  use EndpointsWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", EndpointsWeb do
    pipe_through :api

    post "/register", UserController, :create
    post "/login", UserController, :login
    resources "/users", UserController, except: [:new, :edit]
  end
end
