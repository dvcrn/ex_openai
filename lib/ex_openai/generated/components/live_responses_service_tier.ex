defmodule ExOpenAI.Components.LiveResponsesServiceTier do
  @moduledoc """
  Module for representing the OpenAI schema LiveResponsesServiceTier.

  ## Type

  `:auto | :default | :fast_tier_temp_pilot | :flex | :priority | :ultrafast`

  ## Allowed Values

  `"auto"`, `"default"`, `"fast_tier_temp_pilot"`, `"flex"`, `"priority"`, `"ultrafast"`
  """
  @type t() :: ((((:auto | :default) | :fast_tier_temp_pilot) | :flex) | :priority) | :ultrafast
  @type input() ::
          (((((:auto | :default) | :fast_tier_temp_pilot) | :flex) | :priority) | :ultrafast)
          | String.t()
end
