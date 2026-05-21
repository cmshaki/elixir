defmodule Subscriber do
  defstruct name: "", paid: false, over_18: true
end

IO.puts(s1 = %Subscriber{})
IO.puts(s2 = %Subscriber{name: "Dave"})
IO.puts(s3 = %Subscriber{name: "Mary", paid: true})
IO.puts(s3.name)
IO.puts(%Subscriber{name: a_name} = s3)
IO.puts(%Subscriber{name: "Mary", over_18: true, paid: true})

defmodule Attendee do
  defstruct name: "", paid: false, over_18: true

  def may_attend_after_party(attendee = %Attendee{}) do
    attendee.paid && attendee.over_18
  end

  def print_vip_badge(%Attendee{name: name}) when name != "" do
    IO.puts("Very cheap badge for #{name}")
  end

  def print_vip_badge(%Attendee{}) do
    raise "missing name for badge"
  end
end

a1 = %Attendee{name: "Dave", over_18: true}
IO.puts(Attendee.may_attend_after_party(a1))
a2 = %Attendee{a1 | paid: true}
IO.puts(Attendee.may_attend_after_party(a2))
a3 = %Attendee{}
IO.puts(Attendee.print_vip_badge(a3))
