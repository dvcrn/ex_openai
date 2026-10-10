defmodule ExOpenAI.Components.BetaInputFidelity do
  @moduledoc """
  Control how much effort the model will exert to match the style and features, especially facial features, of input images. Supports `high` and `low` on `gpt-image-1` and `gpt-image-1.5`; `gpt-image-1-mini` supports only `low`. For `gpt-image-2`, omit this parameter. Defaults to `low` on supported models.

  ## Type

  `:high | :low`

  ## Allowed Values

  `"high"`, `"low"`
  """
  @type t() :: :high | :low
  @type input() :: (:high | :low) | String.t()
end
