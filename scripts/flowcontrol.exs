defmodule FlowControl do
  def case() do
    list = [1, 2, 3]

    case Enum.at(list, 2) do
      1 -> "This won't print"
      3 -> "3 is a match"
      _ -> "Catch all"
    end

    IO.puts("Hello #{name}")
  end

  defmodule Post do
    defstruct(id: nil, title: "", description: "", author: "")
  end

  def post() do
    list = [1, 2, 3]
    post1 = %Post{id: 1, title: "Title No 1", author: "Caesar"}

    case post1 do
      %{author: "Octavian"} -> "Got a post from Octavian"
      %{author: "Caeser"} -> "Got a post from Caeser"
      _ -> "Got a post from Constantine"
    end

    post1 = %{post1 | author: "Anthony"} # update struct

    case post1 do
      %{author: "Octavian"} -> "Got a post from Octavian"
      %{author: "Caeser"} -> "Got a post from Caeser"
      _ -> "Got a post from #{post1.author}"
    end

    ## COND ##
    cond do
      post1.author == "Octavian" -> "Editing a post from Octavian"
      post1.author == "Caeser" -> "Editing a post from Caeser"
      true -> "This is a catch all"
    end

    cond do
      hd(list) == 1 -> "Got a 1" # hd is the head function
      true -> "Head is #{hd(list)}"
    end

    ## IF/ELSE ##
    if true do
      "This will work"
    else
      "Else this will work"
    end
  end
end
