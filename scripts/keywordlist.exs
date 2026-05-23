defmodule KeywordList do
  def klists() do
    data = [a: 1, b: 2]
    [{:a, 1}] = [a: 1]  # keyword list syntax desugars to a list of 2-tuples
    # use `h Keyword` in IEx to browse available Keyword functions
    IO.puts(data[:a])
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
