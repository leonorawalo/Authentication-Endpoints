defmodule EndpointsWeb.Token do
  @salt "user_auth"

  def sign(user) do
    Phoenix.Token.sign(EndpointsWeb.Endpoint, @salt, %{id: user.id})
  end

  def verify(token) do
    case Phoenix.Token.verify(EndpointsWeb.Endpoint, @salt, token, max_age: 86400) do
      {:ok, %{"id" => id}} ->
        user = Endpoints.Accounts.get_user!(id)
        {:ok, user}

      error -> error
    end
  end
end
