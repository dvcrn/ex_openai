defmodule ExOpenAI.Components.BetaPromptCacheMissDiagnosticsBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaPromptCacheMissDiagnosticsBody.

  ## Fields

  * `:cache_missed_tokens` - **required** - `integer()`
    The estimated number of input tokens affected after the first detected divergence.

  * `:comparison_reusable_tokens` - **optional** - `integer()`
    The raw token count of the reusable prefix in the compared response.

  * `:reason` - **required** - `ExOpenAI.Components.BetaCacheMissReasonTypeEnum.t()`
    The reason prompt cache reuse did not occur.

  * `:type` - **required** - `:cache_miss`
    Allowed values: `"cache_miss"`
    Default: `"cache_miss"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          cache_missed_tokens: integer(),
          comparison_reusable_tokens: integer() | nil,
          reason: ExOpenAI.Components.BetaCacheMissReasonTypeEnum.t(),
          type: :cache_miss
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:cache_missed_tokens) => integer(),
              optional(:comparison_reusable_tokens) => integer(),
              required(:reason) => ExOpenAI.Components.BetaCacheMissReasonTypeEnum.input(),
              required(:type) => :cache_miss | String.t()
            }
  defstruct [:cache_missed_tokens, :comparison_reusable_tokens, :reason, :type]
end
