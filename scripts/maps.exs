defmodule Maps do
  def map(name) do
    my_map = %{a: 1, b: 2, c: 3}
    %{a: first, b: second, c: third} = my_map
    %{b: second} = my_map
    IO.puts(first)
    IO.puts(my_map.a)
    # arrow notation used for strings and other data types as keys
    map2 = %{"a" => 1, "b" => 2, "c" => 3}
    # get variable "c"
    %{"c" => c} = map2
    # A lot of features available with default Map function
    map2 = %{map2 | "c" => 4} # update map on variable "c"
    my_map = %{my_map | c: 4} # update regular map
    IO.puts(Map.keys(map2))
    IO.puts(Map.values(map2))
    IO.puts(Map.drop(map2))
    IO.puts(Map.put(map2(:d, 4)))
    IO.puts(Map.has_key?(map2, :d))
    IO.puts({value, updated_map} = Map.pop(map2, :d))
    IO.puts(Map.equal?(map, map2))
    # The simplest way to update a map
    # new_map = %{ old_map | key => value, … }
    # upadating this way will not add a new key
    # to do so use the Map.put_new function
    m = %{a: 1, b: 2, c: 3}
    iex > m1 = %{m | b: "two", c: "three"}
    iex > m2 = %{m1 | a: "one"}
  end
end

Hello.world()
