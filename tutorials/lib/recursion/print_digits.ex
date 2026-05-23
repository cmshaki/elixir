defmodule Tutorials.Recursion.PrintDigits do
  def upto(0), do: 0

  # head recursion: IO.puts runs before the recursive call unwinds
  def upto(nums) do
    IO.puts(nums)
    upto(nums - 1)
  end
end
