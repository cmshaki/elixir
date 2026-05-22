defmodule Charlist do
  def chars() do
    # character list uses single quotes
    char1 = ~c"Bread" # '' is deprecated use ~c"" instead
    IO.put(~c"Hello " ++ char1) # uses double ++ for concatenation
    char = ~c"Bread"
    # IO.puts(i(char))
    # i is a native function that checks type
    # and gives info on whatever is inside its parentheses
    # can be used without parentheses
    IO.puts(is_list(char1)) # In built function to check if is a list
    IO.puts(char ++ ~c" of Life")
    IO.puts(is_list(char))
  end
end
