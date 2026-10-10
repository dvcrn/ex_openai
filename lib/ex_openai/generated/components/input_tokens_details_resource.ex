defmodule ExOpenAI.Components.InputTokensDetailsResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema InputTokensDetailsResource.

  ## Fields

  * `:cache_write_tokens` - **required** - `integer()`
    Format: `int64`
    Constraints: minimum: -2147483648, maximum: 2147483647

  * `:cached_tokens` - **required** - `integer()`
    Format: `int64`
    Constraints: minimum: -2147483648, maximum: 2147483647
  """
  @type t() :: %{__struct__: __MODULE__, cache_write_tokens: integer(), cached_tokens: integer()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{required(:cache_write_tokens) => integer(), required(:cached_tokens) => integer()}
  defstruct [:cache_write_tokens, :cached_tokens]
end
