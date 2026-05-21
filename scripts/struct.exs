# defmodule and defstruct are both macros
defmodule User do
  defstruct username: "", email: "", age: nil
end

user1 = %User{username: "Breakthrough", age: 14, email: "myemail@randomemail.com"}
%{username: username} = user1
username
# updating struct
user1 = %{user1 | age: 21}
