defmodule EndpointsWeb.Api.AuthController do
  use EndpointsWeb, :controller
  alias Endpoints.Users
  alias Endpoints.Guardian

  def register(conn, %{"name" => name, "email" => email, "password" => password}) do
    case Users.create_user(%{name: name, email: email, password: password}) do
      {:ok, user} ->
        conn
        |> put_status(:created)
        |> json(%{
          status: "success",
          message: "User registered successfully.",
          data: %{
            id: user.id,
            name: user.name,
            email: user.email,
            inserted_at: user.inserted_at
          }
        })

      {:error, %Ecto.Changeset{} = changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{
          status: "error",
          message: "Validation failed.",
          errors: format_changeset_errors(changeset)
        })
    end
  end

  def register(conn, _params) do
    conn
    |> put_status(:bad_request)
    |> json(%{
      status: "error",
      message: "Missing required fields: name, email, password"
    })
  end

  def login(conn, %{"email" => email, "password" => password}) do
    case Users.authenticate_user(email, password) do
      {:ok, user} ->
        {:ok, token, _claims} = Guardian.encode_and_sign(user)

        conn
        |> json(%{
          status: "success",
          message: "Login successful.",
          data: %{
            user: %{
              id: user.id,
              name: user.name,
              email: user.email
            },
            token: token
          }
        })

      {:error, _reason} ->
        conn
        |> put_status(:unauthorized)
        |> json(%{
          status: "error",
          message: "Invalid email or password."
        })
    end
  end

  def login(conn, _params) do
    conn
    |> put_status(:bad_request)
    |> json(%{
      status: "error",
      message: "Missing required fields: email, password"
    })
  end

  defp format_changeset_errors(changeset) do
    Ecto.Changeset.traverse_errors(changeset, fn {msg, opts} ->
      Enum.reduce(opts, msg, fn {key, value}, acc ->
        String.replace(acc, "%{#{key}}", to_string(value))
      end)
    end)
  end
end
