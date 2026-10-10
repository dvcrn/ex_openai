defmodule ExOpenAI.Components.BetaResponseSteerInputItemList do
  @moduledoc """
  A non-empty list of message inputs to queue for the response.

  ## Type

  `list(ExOpenAI.Components.BetaResponseSteerInputItem.t())`

  ## Constraints

  * minItems: 1
  """
  @type t() :: list(ExOpenAI.Components.BetaResponseSteerInputItem.t())
  @type input() :: list(ExOpenAI.Components.BetaResponseSteerInputItem.input())
end
