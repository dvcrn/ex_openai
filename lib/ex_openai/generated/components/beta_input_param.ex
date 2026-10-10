defmodule ExOpenAI.Components.BetaInputParam do
  @moduledoc """
  Text, image, or file inputs to the model, used to generate a response.

  Learn more:
  - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
  - [Image inputs](https://developers.openai.com/api/docs/guides/images-vision)
  - [File inputs](https://developers.openai.com/api/docs/guides/file-inputs)
  - [Conversation state](https://developers.openai.com/api/docs/guides/conversation-state)
  - [Function calling](https://developers.openai.com/api/docs/guides/function-calling)


  ## Type

  `String.t() | list(ExOpenAI.Components.BetaInputItem.t())`
  """
  @type t() :: String.t() | list(ExOpenAI.Components.BetaInputItem.t())
  @type input() :: String.t() | list(ExOpenAI.Components.BetaInputItem.input())
end
