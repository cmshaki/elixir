defmodule ListModule do
  # Concatenate Lists
  IO.puts("Concatenate Lists")
  IO.puts([1, 2, 3] ++ [4, 5, 6])

  # Flatten Lists
  IO.puts("Flatten Lists List.flatten")
  IO.puts(List.flatten([[[1, 2, 3], [[4, 5, 6]]]]))

  # Fold Lists
  IO.puts("Fold Lists List.foldl or foldr")
  IO.puts(List.foldl([1, 2, 3], "", fn value, acc -> "#{value}(#{acc})" end))
  IO.puts(List.foldr([1, 2, 3], "", fn value, acc -> "#{value}(#{acc})" end))

  # Update middle of List
  IO.puts("Update List at the middle List.replace_at")
  list = [1, 2, 3]
  IO.puts(List.replace_at(list, 2, "buckle my shoe"))

  # Accessing tuples within lists
  IO.puts("Accessing tuples within lists")
  kw = [{:name, "Dave", {:likes, "Programming"}, {:where, "Dallas", "TX"}}]
  IO.puts(List.keyfind(kw, "Dallas", 1))
  IO.puts(List.keyfind(kw, "Dallas", 2))
  IO.puts(List.keyfind(kw, "TX", 1))
  IO.puts(List.keyfind(kw, "TX", 2))
  IO.puts(List.keyfind(kw, "TX", 1, "No city called TX"))
  IO.puts(kw = List.keydelete(kw, "TX", 2))
  IO.puts(kw = List.keyreplace(kw, :name, 0, {:firstname, "Dave"}))
end
