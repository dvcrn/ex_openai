defmodule ExOpenAI.Components.InputContentParam do
  @moduledoc """
  Content included in an input message.

  ## Type

  `ExOpenAI.Components.InputContentParamInputText.t() | ExOpenAI.Components.InputContentParamInputImage.t()`
  """
  @type t() ::
          ExOpenAI.Components.InputContentParamInputText.t()
          | ExOpenAI.Components.InputContentParamInputImage.t()
  @type input() ::
          ExOpenAI.Components.InputContentParamInputText.input()
          | ExOpenAI.Components.InputContentParamInputImage.input()
end
