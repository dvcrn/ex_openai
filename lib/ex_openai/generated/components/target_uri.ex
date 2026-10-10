defmodule :"Elixir.ExOpenAI.Components.target_uri" do
  @moduledoc """
  URI that should appear in the SIP Refer-To header. Supports values like
  `tel:+14155550123` or `sip:agent@example.com`.

  ## Type

  `String.t()`
  """
  @type t() :: String.t()
  @type input() :: String.t()
end
