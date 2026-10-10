defmodule ExOpenAI.Components.DecisionInput do
  @moduledoc """
  The text or images to evaluate for every question. Provide a text string or user messages containing text and images. Images can be base64 data URLs or publicly accessible HTTP(S) URLs; at most 128 images are allowed across all messages in one request. Files, audio, tools, and item references are not supported.

  ## Type

  `String.t() | list(ExOpenAI.Components.DecisionInputMessage.t())`
  """
  @type t() :: String.t() | list(ExOpenAI.Components.DecisionInputMessage.t())
  @type input() :: String.t() | list(ExOpenAI.Components.DecisionInputMessage.input())
end
