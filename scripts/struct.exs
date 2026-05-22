# defmodule and defstruct are both macros
defmodule User do
  defstruct username: "", email: "", age: 0
end

defmodule TestUser do
  def user() do
    user1 = %User{username: "rivals", age: 14, email: "myemail@randomemail.com"}
    # %{username: username} = user1
    # username
    # updating struct
    user1 = %{user1 | age: 21}
    user1
  end
end
