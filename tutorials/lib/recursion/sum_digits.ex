defmodule Tutorials.Recursion.SumDigits do
  ## HEAD RECURSIVE FUNCTION ##
  def upto(0), do: 0

  def upto(num) do
    # num + upto(num - 1) # slightly more expensive as it takes more memory
    upto_tail_rec(num)
  end

  ## TAIL RECURSIVE FUNCTION ##
  def upto_tail_rec(num, acc \\ 0)
  def upto_tail_rec(0, acc), do: acc
  def upto_tail_rec(num, acc) do
    upto_tail_rec(num - 1, acc + num)
  end
end
