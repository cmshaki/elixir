defmodule Tutorials.Structs.Expense do
  alias Tutorials.Structs.Expense

  defstruct(
    title: "",
    date: nil,
    amount: 0,
    store: ""
  )

  @type t :: %Expense{
          title: String.t(),
          date: Date.t() | nil,
          amount: number(),
          store: String.t()
        }

  @spec sample :: [t()]
  def sample do
    [
      %Expense{title: "Grocery", date: ~D[2023-03-31], amount: 18.99, store: "Metro"},
      %Expense{title: "Phone", date: ~D[2023-04-04], amount: 499.99, store: "Metro"},
      %Expense{title: "Sneakers", date: ~D[2023-04-05], amount: 99.99, store: "Metro"},
      %Expense{title: "Jersey", date: ~D[2023-04-08], amount: 39.99, store: "Metro"}
    ]
  end

  @spec total([t()]) :: number()
  def total(expenses) do
    expenses |> Enum.reduce(0, fn expense, acc -> acc + expense.amount end)
  end

  @spec sort_by_date([t()]) :: [t()]
  def sort_by_date(expenses) do
    expenses |> Enum.sort_by(& &1.date)
  end

  @spec add_expense(t()) :: [t()]
  def add_expense(%Expense{} = expense) do
    [expense | sample()]
  end

  @spec update_amount(String.t(), number()) :: [t()]
  def update_amount(title, amount) do
    # single-element destructure will raise if title matches zero or more than one item
    [item] = sample() |> Enum.filter(fn %{title: expense_title} -> expense_title == title end)
    new_item = %{item | amount: amount}

    [new_item | sample() |> List.delete(item)]
  end
end
