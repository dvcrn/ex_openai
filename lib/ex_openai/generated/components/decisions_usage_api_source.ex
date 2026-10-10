defmodule ExOpenAI.Components.DecisionsUsageApiSource do
  @moduledoc """
  Module for representing the OpenAI schema DecisionsUsageApiSource.

  ## Type

  `:agents_api | :unlabeled`

  ## Allowed Values

  `"agents_api"`, `"unlabeled"`
  """
  @type t() :: :agents_api | :unlabeled
  @type input() :: (:agents_api | :unlabeled) | String.t()
end
