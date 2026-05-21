defmodule Process do
  def do
    my_pid = self()
    IO.puts(my_pid)
  end
end
