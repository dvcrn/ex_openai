defmodule ExOpenAI.Components.VerbosityParam do
  @moduledoc """
  The amount of text the model should produce.

  ## Type

  `:low | :medium | :high`

  ## Allowed Values

  `"low"`, `"medium"`, `"high"`
  """
  @type t() :: (:low | :medium) | :high
  @type input() :: ((:low | :medium) | :high) | String.t()
end
