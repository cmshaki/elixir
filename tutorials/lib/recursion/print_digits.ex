defmodule Tutorials.Recursion.PrintDigits do
  # we can do function overloading as elixir supports pattern matching
  # First function is known as your base case
  def upto(0), do: 0
    # automatic return of the last line no need for return
    # 0
    # returning this atom symbolizes our operation completed succesfully
    # :ok
  # end

  def upto(nums) do
    # 3, 2, 1, 0
    IO.puts(nums)
    upto(nums - 1) # head recursion
    # upto(nums - 1) tail recursion
  end
end
