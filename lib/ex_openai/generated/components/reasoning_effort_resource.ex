defmodule ExOpenAI.Components.ReasoningEffortResource do
  @moduledoc """
  The amount of reasoning effort used by an agent.

  ## Type

  `:none | :minimal | :low | :medium | :high | :xhigh | :max`

  ## Allowed Values

  `"none"`, `"minimal"`, `"low"`, `"medium"`, `"high"`, `"xhigh"`, `"max"`
  """
  @type t() :: (((((:none | :minimal) | :low) | :medium) | :high) | :xhigh) | :max
  @type input() ::
          ((((((:none | :minimal) | :low) | :medium) | :high) | :xhigh) | :max) | String.t()
end
