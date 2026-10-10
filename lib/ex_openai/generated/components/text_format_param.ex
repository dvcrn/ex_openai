defmodule ExOpenAI.Components.TextFormatParam do
  @moduledoc """
  The output format for generated text.

  ## Type

  `ExOpenAI.Components.TextFormatParamText.t() | ExOpenAI.Components.TextFormatParamJsonSchema.t()`
  """
  @type t() ::
          ExOpenAI.Components.TextFormatParamText.t()
          | ExOpenAI.Components.TextFormatParamJsonSchema.t()
  @type input() ::
          ExOpenAI.Components.TextFormatParamText.input()
          | ExOpenAI.Components.TextFormatParamJsonSchema.input()
end
