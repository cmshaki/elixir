defmodule Maps do
  def map(name) do
    my_map = %{a: 1, b: 2, c: 3}
    %{a: first, b: second, c: third} = my_map
    %{b: second} = my_map
    IO.puts(first)
    IO.puts(my_map.a)
    # use => arrow notation when keys are not atoms
    map2 = %{"a" => 1, "b" => 2, "c" => 3}
    %{"c" => c} = map2
    map2 = %{map2 | "c" => 4}
    my_map = %{my_map | c: 4}
    IO.puts(Map.keys(map2))
    IO.puts(Map.values(map2))
    IO.puts(Map.drop(map2))
    IO.puts(Map.put(map2(:d, 4)))
    IO.puts(Map.has_key?(map2, :d))
    IO.puts({value, updated_map} = Map.pop(map2, :d))
    IO.puts(Map.equal?(map, map2))
    # %{map | key: val} updates existing keys only — use Map.put_new/3 to add new keys
    m = %{a: 1, b: 2, c: 3}
    iex > m1 = %{m | b: "two", c: "three"}
    iex > m2 = %{m1 | a: "one"}
  end
end

Hello.world()
