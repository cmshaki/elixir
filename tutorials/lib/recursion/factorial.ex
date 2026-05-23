defmodule Tutorials.Recursion.Factorial do
  # head recursion
  def of(0), do: 1
  def of(num), do: num * of(num - 1)

  # tail recursion — accumulator carries the running product
  def of_tl(num, acc \\ 1)
  def of_tl(1, acc), do: acc

  def of_tl(num, acc) do
    of_tl(num - 1, acc * num)
  end
end
