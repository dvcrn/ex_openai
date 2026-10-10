defmodule ExOpenAI.Components.FunctionCallOutputResource do
  @moduledoc """
  The text or model-input content supplied as a function result.

  ## Type

  `String.t() | list(ExOpenAI.Components.InputContentResource.t())`
  """
  @type t() :: String.t() | list(ExOpenAI.Components.InputContentResource.t())
  @type input() :: String.t() | list(ExOpenAI.Components.InputContentResource.input())
end
