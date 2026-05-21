defmodule Atom do
  def atoms() do
    :error
    :random
    {:error, reason} = {:error, "File not found"}
    {:ok, msg} = {:ok, "status 200 ok"}
    IO.puts(:error)
    IO.puts(reason)
    IO.puts(:ok)
    IO.puts(msg)
  end
end

Atom.atoms()
