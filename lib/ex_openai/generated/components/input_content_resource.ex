defmodule ExOpenAI.Components.InputContentResource do
  @moduledoc """
  User-provided content recorded in a session item.

  ## Type

  `ExOpenAI.Components.InputContentResourceInputText.t() | ExOpenAI.Components.InputContentResourceInputImage.t()`
  """
  @type t() ::
          ExOpenAI.Components.InputContentResourceInputText.t()
          | ExOpenAI.Components.InputContentResourceInputImage.t()
  @type input() ::
          ExOpenAI.Components.InputContentResourceInputText.input()
          | ExOpenAI.Components.InputContentResourceInputImage.input()
end
