defmodule Endpoints.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      EndpointsWeb.Telemetry,
      Endpoints.Repo,
      {DNSCluster, query: Application.get_env(:endpoints, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Endpoints.PubSub},
      # Start a worker by calling: Endpoints.Worker.start_link(arg)
      # {Endpoints.Worker, arg},
      # Start to serve requests, typically the last entry
      EndpointsWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Endpoints.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    EndpointsWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
