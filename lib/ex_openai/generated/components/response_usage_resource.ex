defmodule ExOpenAI.Components.ResponseUsageResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ResponseUsageResource.

  ## Fields

  * `:input_tokens` - **required** - `integer()`
    Format: `int64`
    Constraints: minimum: -2147483648, maximum: 2147483647

  * `:input_tokens_details` - **required** - `ExOpenAI.Components.InputTokensDetailsResource.t()`

  * `:output_tokens` - **required** - `integer()`
    Format: `int64`
    Constraints: minimum: -2147483648, maximum: 2147483647

  * `:output_tokens_details` - **required** - `ExOpenAI.Components.OutputTokensDetailsResource.t()`

  * `:total_tokens` - **required** - `integer()`
    Format: `int64`
    Constraints: minimum: -2147483648, maximum: 2147483647
  """
  @type t() :: %{
          __struct__: __MODULE__,
          input_tokens: integer(),
          input_tokens_details: ExOpenAI.Components.InputTokensDetailsResource.t(),
          output_tokens: integer(),
          output_tokens_details: ExOpenAI.Components.OutputTokensDetailsResource.t(),
          total_tokens: integer()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:input_tokens) => integer(),
              required(:input_tokens_details) =>
                ExOpenAI.Components.InputTokensDetailsResource.input(),
              required(:output_tokens) => integer(),
              required(:output_tokens_details) =>
                ExOpenAI.Components.OutputTokensDetailsResource.input(),
              required(:total_tokens) => integer()
            }
  defstruct [
    :input_tokens,
    :input_tokens_details,
    :output_tokens,
    :output_tokens_details,
    :total_tokens
  ]
end
