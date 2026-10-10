defmodule ExOpenAI.Components.WebSearchModeResource do
  @moduledoc """
  The source used for web search results.

  ## Type

  `:disabled | :cached | :live`

  ## Allowed Values

  `"disabled"`, `"cached"`, `"live"`
  """
  @type t() :: (:disabled | :cached) | :live
  @type input() :: ((:disabled | :cached) | :live) | String.t()
end
