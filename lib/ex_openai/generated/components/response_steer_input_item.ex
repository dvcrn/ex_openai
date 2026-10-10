defmodule ExOpenAI.Components.ResponseSteerInputItem do
  @moduledoc """
  Module for representing the OpenAI schema ResponseSteerInputItem.

  ## Type

  `ExOpenAI.Components.UserMessageItemParam.t() | ExOpenAI.Components.FunctionCallOutputItemParam.t()`
  """
  @type t() ::
          ExOpenAI.Components.UserMessageItemParam.t()
          | ExOpenAI.Components.FunctionCallOutputItemParam.t()
  @type input() ::
          ExOpenAI.Components.UserMessageItemParam.input()
          | ExOpenAI.Components.FunctionCallOutputItemParam.input()
end
