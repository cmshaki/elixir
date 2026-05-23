defmodule Strings do
  def do
    name = "Bread"
    <<"Br", rest::binary>> = name  # binary pattern match on a string prefix
    IO.puts(rest)
    <<head::binary-size(2), rest::binary>> = name  # extract first 2 bytes as `head`
    IO.puts(rest)
    "a" <> rest = "avenger"  # string match — `rest` captures everything after "a"
    IO.puts(rest)
    msg = "Hello " <> name
    IO.puts(?0)  # ?0 is the integer codepoint of the character '0' (48)
    IO.puts(msg)
  end
end
