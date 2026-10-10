defmodule ExOpenAI.Components.DecisionInputContent do
  @moduledoc """
  Text evidence or an ordered list of text and image parts.

  ## Type

  `String.t() | ExOpenAI.Components.DecisionInputContentParts.t()`
  """
  @type t() :: String.t() | ExOpenAI.Components.DecisionInputContentParts.t()
  @type input() :: String.t() | ExOpenAI.Components.DecisionInputContentParts.input()
end
