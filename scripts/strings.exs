defmodule Strings do
  def do
    name = "Bread"
    <<"Br", rest::binary>> = name
    # using <<>> shows string character values e.g 79 for O
    IO.puts(rest)
    <<head::binary-size(2), rest::binary>> = name
    # shows string character value for the head with "Br"
    # shows "ead value for the rest variable
    IO.puts(rest)
    "a" <> all = "avenger" # all is similar to an array tail
    IO.puts(all)
    msg = "Hello " <> name # Concatinating strings
    IO.puts(?0) # This will print out the charcter value of O
    IO.puts(msg)
  end
end
