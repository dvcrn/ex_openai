defmodule ExOpenAI.Components.SessionSpendControlParam do
  use ExOpenAI.Jason

  @moduledoc """
  Sets the session-wide limit without changing recorded spend.

  ## Fields

  * `:limit` - **required** - `integer() | nil`
    Positive USD cents, or null to remove the limit.
    Format: `int64`
    Constraints: minimum: 1, maximum: 4503599627370495
  """
  @type t() :: %{__struct__: __MODULE__, limit: integer() | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:limit) => integer() | nil}
  defstruct [:limit]
end
