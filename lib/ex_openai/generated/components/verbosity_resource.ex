defmodule ExOpenAI.Components.VerbosityResource do
  @moduledoc """
  The amount of text produced by an agent.

  ## Type

  `:low | :medium | :high`

  ## Allowed Values

  `"low"`, `"medium"`, `"high"`
  """
  @type t() :: (:low | :medium) | :high
  @type input() :: ((:low | :medium) | :high) | String.t()
end
