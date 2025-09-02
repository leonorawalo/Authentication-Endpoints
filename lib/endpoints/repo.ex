defmodule Endpoints.Repo do
  use Ecto.Repo,
    otp_app: :endpoints,
    adapter: Ecto.Adapters.MyXQL
end
