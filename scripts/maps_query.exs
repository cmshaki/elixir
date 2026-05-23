defmodule MapsQueryModule do
  people = [
    %{name: "Grumpy", height: 1.24},
    %{name: "Dave", height: 1.88},
    %{name: "Dopey", height: 1.32},
    %{name: "Shaquille", height: 2.16},
    %{name: "Sneezy", height: 1.28}
  ]

  # for comprehension with a guard — height > 1.5 filters the collection
  def checkPeoplesHeight do
    IO.inspect(for person = %{height: height} <- people, height > 1.5, do: person)
  end

  defmodule HotelRoom do
    def book(%{name: name, height: height})
        when height > 1.9 do
      IO.puts("Need extra-long bed for #{name}")
    end

    def book(%{name: name, height: height})
        when height < 1.3 do
      IO.puts("Need low shower controls for #{name}")
    end

    def book(person) do
      IO.puts("Need regular bed for #{person.name}")
    end
  end

  IO.puts(people |> Enum.each(&HotelRoom.book/1))

  def keys do
    data = %{name: "Dave", state: "TX", likes: "Elixir"}

    # ^key pins the loop variable so it matches the map key rather than rebinding
    for key <- [:name, :likes] do
      %{^key => value} = data
      value
    end
  end
end
