defmodule Charlist do
  def chars() do
    char1 = ~c"Bread"  # use the ~c"" sigil; single-quoted '' syntax is deprecated
    IO.put(~c"Hello " ++ char1)
    char = ~c"Bread"
    IO.puts(is_list(char1))
    IO.puts(char ++ ~c" of Life")
    IO.puts(is_list(char))
  end
end
