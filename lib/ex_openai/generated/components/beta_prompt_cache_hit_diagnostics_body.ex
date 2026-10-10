defmodule ExOpenAI.Components.BetaPromptCacheHitDiagnosticsBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaPromptCacheHitDiagnosticsBody.

  ## Fields

  * `:type` - **required** - `:cache_hit`
    Allowed values: `"cache_hit"`
    Default: `"cache_hit"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :cache_hit}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :cache_hit | String.t()}
  defstruct [:type]
end
