defmodule :"Elixir.ExOpenAI.Components.InputTokensDetailsResource-2" do
  use ExOpenAI.Jason

  @moduledoc """
  A breakdown of input token usage for a session or turn.

  ## Fields

  * `:cached_tokens` - **required** - `integer()`
    The number of input tokens retrieved from the prompt cache.
    Format: `int64`
  """
  @type t() :: %{__struct__: __MODULE__, cached_tokens: integer()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:cached_tokens) => integer()}
  defstruct [:cached_tokens]
end
