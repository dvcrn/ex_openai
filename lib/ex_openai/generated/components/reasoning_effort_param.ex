defmodule ExOpenAI.Components.ReasoningEffortParam do
  @moduledoc """
  The amount of reasoning effort the model should use.

  ## Type

  `:none | :minimal | :low | :medium | :high | :xhigh | :max`

  ## Allowed Values

  `"none"`, `"minimal"`, `"low"`, `"medium"`, `"high"`, `"xhigh"`, `"max"`
  """
  @type t() :: (((((:none | :minimal) | :low) | :medium) | :high) | :xhigh) | :max
  @type input() ::
          ((((((:none | :minimal) | :low) | :medium) | :high) | :xhigh) | :max) | String.t()
end
