defmodule ExOpenAI.Components.MessageContentResource do
  @moduledoc """
  A content part in a session message.

  ## Type

  `ExOpenAI.Components.MessageContentResourceInputText.t() | ExOpenAI.Components.MessageContentResourceInputImage.t() | ExOpenAI.Components.MessageContentResourceOutputText.t()`
  """
  @type t() ::
          (ExOpenAI.Components.MessageContentResourceInputText.t()
           | ExOpenAI.Components.MessageContentResourceInputImage.t())
          | ExOpenAI.Components.MessageContentResourceOutputText.t()
  @type input() ::
          (ExOpenAI.Components.MessageContentResourceInputText.input()
           | ExOpenAI.Components.MessageContentResourceInputImage.input())
          | ExOpenAI.Components.MessageContentResourceOutputText.input()
end
