defmodule ExOpenAI.Components.OutputTokensDetailsResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema OutputTokensDetailsResource.

  ## Fields

  * `:reasoning_tokens` - **required** - `integer()`
    Format: `int64`
    Constraints: minimum: -2147483648, maximum: 2147483647
  """
  @type t() :: %{__struct__: __MODULE__, reasoning_tokens: integer()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:reasoning_tokens) => integer()}
  defstruct [:reasoning_tokens]
end
