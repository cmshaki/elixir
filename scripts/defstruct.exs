defmodule Subscriber do
  defstruct name: "", paid: false, over_18: true
end

defmodule Subs do
  s1 = %Subscriber{}
  s1
  s2 = %Subscriber{name: "Dave"}
  s2
  s3 = %Subscriber{name: "Mary", paid: true}
  s3.name
  %Subscriber{name: a_name} = s3
  %Subscriber{name: "Mary", over_18: true, paid: true}
end

defmodule Attendee do
  defstruct name: "", paid: false, over_18: true

  def may_attend_after_party(attendee = %Attendee{}) do
    attendee.paid && attendee.over_18
  end

  # guard + pattern match: first clause handles non-empty names; second raises
  def print_vip_badge(%Attendee{name: name}) when name != "" do
    IO.puts("Very cheap badge for #{name}")
  end

  def print_vip_badge(%Attendee{}) do
    raise "missing name for badge"
  end
end

defmodule Atts do
  a1 = %Attendee{name: "Dave", over_18: true}
  IO.puts(Attendee.may_attend_after_party(a1))
  a2 = %Attendee{a1 | paid: true}
  IO.puts(Attendee.may_attend_after_party(a2))
  a3 = %Attendee{}
  # print_vip_badge(a3) would raise because a3 has no name
end
