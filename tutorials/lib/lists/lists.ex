defmodule Tutorials.Lists do
  @moduledoc """

  Function Summary:

  1. sum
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

  # <--------------------- Reverse --------------------->
  @spec reverse([any()], [any()]) :: [any()]
  def reverse(elements, acc \\ [])
  def reverse([], acc), do: acc

  def reverse([h | t], acc) do
    reverse(t, [h | acc])
  end

  # <--------------------- Map --------------------->
  # annonymous functions need dot notation to be called
  # e.g double = fn x -> x * 2 end
  # double.(2)
  @spec map([any()], (any() -> any()), [any()]) :: [any()]
  def map(elements, func, acc \\ [])
  def map([], _, acc), do: reverse(acc)
  def map([h | t], func, acc), do: map(t, func, [func.(h) | acc])
  # e.g Tutorials.Lists.reverse(Tutorials.Lists.map([1,2,3], fn x -> x *2 end))
  # A simpler way is to use the pipeline operator
  # Tutorials.Lists.map([1,2,3], fn x -> x *2 end) |> Tutorials.Lists.reverse()
  # double = fn x -> x * 2 end
  # [1, 2, 3, 4] |> Tutorials.Lists.map(double) |> Tutorials.Lists.reverse
  # [1, 2, 3, 4] |> Tutorials.Lists.map(double) |> Enum.reverse
  # first argument is passed automatically when using a pipeline operator

  # <--------------------- Concat --------------------->
  # [1, 2, 3] ++ [4, 5, 6]
  @spec concat([any()], [any()]) :: [any()]
  def concat(src, dst), do: concat(src |> reverse(), dst)

  @spec concat_func([any()], [any()]) :: [any()]
  defp concat_func([], dst), do: dst # defp is a private function
  defp concat_func([h | t], dst), do: concat_func(t, [h | dst])

  # <--------------------- FlatMap --------------------->

  def flat_map(elements, func, acc \\ [])
  def flat_map(elements, func, ac). do: acc
  def flat_map([h | t], func, acc), do: flat_map(t, func, func.(h))

end
