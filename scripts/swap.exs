defmodule Swapper do
  # pattern matches two elements at a time; raises on odd-length lists
  def swap([]), do: []
  def swap([a, b | tail]), do: [b, a | swap(tail)]
  def swap([_]), do: raise("Can't swap a list with an odd number of elements")
end
