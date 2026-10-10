defmodule ExOpenAI.Components.ResponseSteerInputItemList do
  @moduledoc """
  A non-empty list of message inputs to queue for the response.

  ## Type

  `list(ExOpenAI.Components.ResponseSteerInputItem.t())`

  ## Constraints

  * minItems: 1
  """
  @type t() :: list(ExOpenAI.Components.ResponseSteerInputItem.t())
  @type input() :: list(ExOpenAI.Components.ResponseSteerInputItem.input())
end
