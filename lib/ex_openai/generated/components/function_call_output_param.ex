defmodule ExOpenAI.Components.FunctionCallOutputParam do
  @moduledoc """
  A function result represented as text or supported model-input content.

  ## Type

  `String.t() | list(ExOpenAI.Components.InputContentParam.t())`
  """
  @type t() :: String.t() | list(ExOpenAI.Components.InputContentParam.t())
  @type input() :: String.t() | list(ExOpenAI.Components.InputContentParam.input())
end
