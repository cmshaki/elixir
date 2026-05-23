# defmodule and defstruct are both macros
defmodule User do
  defstruct username: "", email: "", age: 0
end

defmodule TestUser do
  def user() do
    user1 = %User{username: "rivals", age: 14, email: "myemail@randomemail.com"}
    user1 = %{user1 | age: 21}  # update a field with the struct update syntax
    user1
  end
end
