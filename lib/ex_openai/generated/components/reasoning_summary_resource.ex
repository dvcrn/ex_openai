defmodule ExOpenAI.Components.ReasoningSummaryResource do
  @moduledoc """
  The reasoning summary format requested from an agent.

  ## Type

  `:concise | :detailed | :auto`

  ## Allowed Values

  `"concise"`, `"detailed"`, `"auto"`
  """
  @type t() :: (:concise | :detailed) | :auto
  @type input() :: ((:concise | :detailed) | :auto) | String.t()
end
