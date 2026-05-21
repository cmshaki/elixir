defmodule Tutorials.Recursion.Factorial do
  ## HEAD RECURSION ##
  def of(0), do: 1
  def of(num), do: num * of(num - 1)

  ## TAIL RECURSION ##
  def of_tl(num, acc \\ 1) # default acc value is 1
  def of_tl(1, acc), do: acc

  def of_tl(num, acc) do
    of_tl(num - 1, acc * num)
  end
end
