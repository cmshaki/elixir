defmodule Tutorials.Recursion.SumDigits do
  # head recursion — delegates immediately to the tail-recursive version
  def upto(0), do: 0
  def upto(num), do: upto_tail_rec(num)

  # tail recursion — avoids growing the call stack with an accumulator
  def upto_tail_rec(num, acc \\ 0)
  def upto_tail_rec(0, acc), do: acc
  def upto_tail_rec(num, acc) do
    upto_tail_rec(num - 1, acc + num)
  end
end
