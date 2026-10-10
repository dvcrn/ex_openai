defmodule ExOpenAI.Components.LiveReasoningEffort do
  @moduledoc """
  Module for representing the OpenAI schema LiveReasoningEffort.

  ## Type

  `:none | :minimal | :low | :medium | :high | :xhigh`

  ## Allowed Values

  `"none"`, `"minimal"`, `"low"`, `"medium"`, `"high"`, `"xhigh"`
  """
  @type t() :: ((((:none | :minimal) | :low) | :medium) | :high) | :xhigh
  @type input() :: (((((:none | :minimal) | :low) | :medium) | :high) | :xhigh) | String.t()
end
