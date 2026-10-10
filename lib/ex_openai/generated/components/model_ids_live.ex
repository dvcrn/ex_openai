defmodule ExOpenAI.Components.ModelIdsLive do
  @moduledoc """
  The Live model. Required in the session configuration for every transport; do not pass it as a URL query parameter.

  ## Type

  `String.t() | :"gpt-live-1"`
  """
  @type t() :: String.t() | :"gpt-live-1"
  @type input() :: String.t() | :"gpt-live-1" | String.t()
end
