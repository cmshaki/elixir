defmodule Customer do
  defstruct name: "", company: ""
end

defmodule BugReport do
  defstruct owner: %Customer{}, details: "", severity: 1
end

IO.puts(
  report = %BugReport{owner: %Customer{name: "Dave", company: "Pragmatic"}, details: "broken"}
)

IO.puts(report.owner.company)
IO.puts(report(%BugReport{report | owner: %Customer{report.owner | company: "PragProg"}}))
IO.puts(put_in(report.owner.company, "PragProg"))
IO.puts(update_in(report.owner.name, &("Mr. " <> &1)))

# If you are using the nested accessor functions on keyword lists
# and maps or non-struct data structures you can access properties
# through atoms
IO.puts(report = %{owner: %{name: "Dave", company: "Pragmatic"}, severity: 1})
IO.puts(put_in(report[:owner][:company], "PragProg"))
IO.puts(update_in(report[:owner][:name], &("Mr. " <> &1)))
