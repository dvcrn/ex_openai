defmodule ExOpenAI.Components.TextFormatResource do
  @moduledoc """
  The effective output format for generated text.

  ## Type

  `ExOpenAI.Components.TextFormatResourceText.t() | ExOpenAI.Components.TextFormatResourceJsonSchema.t()`
  """
  @type t() ::
          ExOpenAI.Components.TextFormatResourceText.t()
          | ExOpenAI.Components.TextFormatResourceJsonSchema.t()
  @type input() ::
          ExOpenAI.Components.TextFormatResourceText.input()
          | ExOpenAI.Components.TextFormatResourceJsonSchema.input()
end
