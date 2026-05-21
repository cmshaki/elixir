defmodule Tuple do
  def tuples() do
    # Don't use more than 3/4 elements
    {a, b} = {1, 2}
    {:reply, msg, state} = {:reply, "Octallium found!", ["Octallium", "Louis", "Chiko"]}
    IO.puts(a)
    IO.puts(b)
  end
end

Atom.atoms()
