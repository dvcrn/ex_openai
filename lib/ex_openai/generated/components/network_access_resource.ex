defmodule ExOpenAI.Components.NetworkAccessResource do
  @moduledoc """
  The network access mode for an OpenAI-hosted environment.

  ## Type

  `:enabled | :disabled | :restricted`

  ## Allowed Values

  `"enabled"`, `"disabled"`, `"restricted"`
  """
  @type t() :: (:enabled | :disabled) | :restricted
  @type input() :: ((:enabled | :disabled) | :restricted) | String.t()
end
