defmodule ExOpenAI.Components.DecisionsUsageBucketWidth do
  @moduledoc """
  Module for representing the OpenAI schema DecisionsUsageBucketWidth.

  ## Type

  `:"1m" | :"1h" | :"1d"`

  ## Allowed Values

  `"1m"`, `"1h"`, `"1d"`
  """
  @type t() :: (:"1m" | :"1h") | :"1d"
  @type input() :: ((:"1m" | :"1h") | :"1d") | String.t()
end
