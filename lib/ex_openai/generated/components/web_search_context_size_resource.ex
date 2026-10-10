defmodule ExOpenAI.Components.WebSearchContextSizeResource do
  @moduledoc """
  The amount of web search context made available to the model.

  ## Type

  `:low | :medium | :high`

  ## Allowed Values

  `"low"`, `"medium"`, `"high"`
  """
  @type t() :: (:low | :medium) | :high
  @type input() :: ((:low | :medium) | :high) | String.t()
end
