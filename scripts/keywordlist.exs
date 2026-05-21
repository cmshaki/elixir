defmodule KeywordList do
  def klists() do
    data = [a: 1, b: 2]
    # Saved as an atom and item
    [{:a, 1}] = [a: 1]
    # Keyword function can be used to work
    # with Keyword Lists
    # Use helper function h or Keyword. to see methods
    IO.puts(data[:a]) # Get value of :a
    IO.puts(data[:b])
  end
end

defmodule Canvas do
  @defaults [fg: "black", bg: "white", font: "Merriweather"]
  def draw_text(text, options \\ []) do
    options = Keyword.merge(@defaults, options)
    IO.puts("Drawing text #{inspect(text)}")
    IO.puts("Foreground: #{options[:fg]}")
    IO.puts("Background: #{Keyword.get(options, :bg)}")
    IO.puts("Font: #{Keyword.get(options, :font)}")
    IO.puts("Pattern: #{Keyword.get(options, :pattern, "solid")}")
    IO.puts("Style: #{inspect(Keyword.get_values(options, :style))}")
  end
end

Atom.atoms()
