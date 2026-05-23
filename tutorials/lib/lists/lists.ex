defmodule Tutorials.Lists do
  @moduledoc """
  Custom list operations implemented with pattern matching and tail recursion.
  """

  @doc """
  Returns the sum of numbers in a list.
  """
  @spec sum(list(number())) :: number()
  def sum(nums), do: sum_tail_rec(nums)

  @spec sum_simple(list(number())) :: number()
  def sum_simple([]), do: 0
  def sum_simple([h | t]), do: h + sum_simple(t)

  @spec sum_tail_rec(list(number()), integer()) :: number()
  def sum_tail_rec(nums, acc \\ 0)
  def sum_tail_rec([], acc), do: acc

  def sum_tail_rec([h | t], acc) do
    sum_tail_rec(t, h + acc)
  end

  @spec reverse([any()], [any()]) :: [any()]
  def reverse(elements, acc \\ [])
  def reverse([], acc), do: acc

  def reverse([h | t], acc) do
    reverse(t, [h | acc])
  end

  # accumulates in reverse order, so reverse/1 is called on the result
  @spec map([any()], (any() -> any()), [any()]) :: [any()]
  def map(elements, func, acc \\ [])
  def map([], _, acc), do: reverse(acc)
  def map([h | t], func, acc), do: map(t, func, [func.(h) | acc])

  @spec concat([any()], [any()]) :: [any()]
  def concat(src, dst), do: concat(src |> reverse(), dst)

  @spec concat_func([any()], [any()]) :: [any()]
  defp concat_func([], dst), do: dst
  defp concat_func([h | t], dst), do: concat_func(t, [h | dst])

  def flat_map(elements, func, acc \\ [])
  def flat_map(_, _, acc), do: acc
  def flat_map([h | t], func, acc), do: flat_map(t, func, func.(h))

end
