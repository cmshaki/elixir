defmodule Tutorials.Auth.Login do
  # in-memory user store simulating a database
  @users ["Coco", "Cece", "Louis", "Chiko"]

  def authenticate(user) when user in @users, do: {:ok, "authorized"}
  def authenticate(_), do: {:error, "unauthorized"}

  def verify_password(user, _password) when user in @users, do: {:ok, "password verified"}
  def verify_password(_user, _password), do: {:error, "wrong password"}

  # `with` chains two checks; the `else` block handles any {:error, _} from either step
  def login(user, password) do
    with {:ok, _} <- authenticate(user),
         {:ok, _} <- verify_password(user, password) do
      {:ok, "#{user} logged in successfully"}
    else
      {:error, msg} -> {:error, msg}
      _ -> :unauthorized
    end
  end
end
