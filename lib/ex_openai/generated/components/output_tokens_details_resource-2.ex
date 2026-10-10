defmodule :"Elixir.ExOpenAI.Components.OutputTokensDetailsResource-2" do
  use ExOpenAI.Jason

  @moduledoc """
  A breakdown of output token usage for a session or turn.

  ## Fields

  * `:reasoning_tokens` - **required** - `integer()`
    The number of output tokens used for reasoning.
    Format: `int64`
  """
  @type t() :: %{__struct__: __MODULE__, reasoning_tokens: integer()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:reasoning_tokens) => integer()}
  defstruct [:reasoning_tokens]
end
