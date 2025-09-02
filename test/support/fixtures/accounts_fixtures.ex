defmodule Endpoints.AccountsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Endpoints.Accounts` context.
  """

  @doc """
  Generate a account.
  """
  def account_fixture(attrs \\ %{}) do
    {:ok, account} =
      attrs
      |> Enum.into(%{
        account_id: "some account_id",
        created_at: ~U[2025-08-21 06:57:00Z]
      })
      |> Endpoints.Accounts.create_account()

    account
  end
end
