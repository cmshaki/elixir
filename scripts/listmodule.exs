defmodule ListModule do
  IO.puts("Concatenate Lists")
  IO.puts([1, 2, 3] ++ [4, 5, 6])

  IO.puts("Flatten Lists — List.flatten")
  IO.puts(List.flatten([[[1, 2, 3], [[4, 5, 6]]]]))

  # foldl processes left-to-right; foldr processes right-to-left
  IO.puts("Fold Lists — List.foldl / List.foldr")
  IO.puts(List.foldl([1, 2, 3], "", fn value, acc -> "#{value}(#{acc})" end))
  IO.puts(List.foldr([1, 2, 3], "", fn value, acc -> "#{value}(#{acc})" end))

  IO.puts("Replace at index — List.replace_at")
  list = [1, 2, 3]
  IO.puts(List.replace_at(list, 2, "buckle my shoe"))

  # List.keyfind/3 takes (list, value, index_within_tuple)
  IO.puts("Tuple search — List.keyfind / keydelete / keyreplace")
  kw = [{:name, "Dave", {:likes, "Programming"}, {:where, "Dallas", "TX"}}]
  IO.puts(List.keyfind(kw, "Dallas", 1))
  IO.puts(List.keyfind(kw, "Dallas", 2))
  IO.puts(List.keyfind(kw, "TX", 1))
  IO.puts(List.keyfind(kw, "TX", 2))
  IO.puts(List.keyfind(kw, "TX", 1, "No city called TX"))
  IO.puts(kw = List.keydelete(kw, "TX", 2))
  IO.puts(kw = List.keyreplace(kw, :name, 0, {:firstname, "Dave"}))
end
