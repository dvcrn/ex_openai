defmodule ExOpenAI.Components.BetaResponseSteerInputItem do
  @moduledoc """
  Module for representing the OpenAI schema BetaResponseSteerInputItem.

  ## Type

  `ExOpenAI.Components.BetaUserMessageItemParam.t() | ExOpenAI.Components.BetaFunctionCallOutputItemParam.t()`
  """
  @type t() ::
          ExOpenAI.Components.BetaUserMessageItemParam.t()
          | ExOpenAI.Components.BetaFunctionCallOutputItemParam.t()
  @type input() ::
          ExOpenAI.Components.BetaUserMessageItemParam.input()
          | ExOpenAI.Components.BetaFunctionCallOutputItemParam.input()
end
