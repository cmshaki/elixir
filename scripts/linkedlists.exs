defmodule LinkedLists do
  # Lists in Elixir are Single Linked Lists
  # Linked Lists are Recursive in nature
  def map([], _func) do
    []
  end

  def map([head | tail], func) do
    [func.(head) | map(tail, func)]
  end

  def reduce([], value, _), do: value

  def reduce([head | tail], value, func), do: reduce(tail, func.(head, value), func)

  def mapsum([], _func), do: 0

  def mapsum([head | tail], func), do: func.(head) + mapsum(tail, func)

  def max([head | []]), do: head

  def max([head1 | [head2 | tail]]) do
    if(head1 > head2) do
      max([head1 | tail])
    else
      max([head2 | tail])
    end
  end

  def caesar([head | []], n), do: [head + n | []]

  def caesar([head | tail], n), do: [head + n | caesar(tail, n)]

  def span(from, to, [head | tail]) do
    if from < to do
      [head, from | span(from + 1, to, tail)]
    else
      [head, from | tail]
    end
  end

  def span(from, to, []), do: span(from + 1, to, [from])

  def span(from, to, _) do
    cond do
      to < from -> raise "To can't be lesser than from"
      to == from -> raise "To and from cannot be equal"
      true -> raise "Something went wrong"
    end
  end

  def lists() do
    list = ["a", "b", "c"]
    [first, _, _] = list
    IO.puts(first)
    [_, _, third] = list # Ignore first and second value
    [head | tail] = list
    IO.puts(Enum.at(list, 0))
    # Enum inbuilt function to get index
    # h is an inbuilt helper function that
    # can show documentation e.g h Enum
    IO.puts(Enum.)
    # Shows all enum functions
    IO.puts(third)
    # head
    IO.puts(hd(list))
    # tail
    list = [head | tail ++ ["d"]]
    # Pipe operator also known as cons
    IO.puts(tl(list))
    # tl function ignores the head value
    # and returns the tail
    newlist = [3 | []]
    IO.puts(tl(newlist))
    newlist = [2, [3 | []]]
    IO.puts(tl(newlist))
    newlist = [1 | [2 | [3 | []]]]
    IO.puts(tl(newlist))
    IO.puts(head)
    IO.puts(tail)
  end
end

defmodule ListLen do
  def len([]), do: 0
  def len([_head | tail]), do: 1 + len(tail)
end

defmodule SquareList do
  def square([]), do: []
  def square([head | tail]), do: [head * head | square(tail)]
end

defmodule AddByOneList do
  def square([]), do: []
  def square([head | tail]), do: [head + 1 | square(tail)]
end

defmodule Factorial do
  def fact(0), do: 0
  def fact(num), do: num * num + fact(num - 1)
end

defmodule MapFunc do
end
