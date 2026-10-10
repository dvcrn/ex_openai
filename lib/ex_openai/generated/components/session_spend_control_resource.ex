defmodule ExOpenAI.Components.SessionSpendControlResource do
  use ExOpenAI.Jason

  @moduledoc """
  Session-wide spending control, present only when a limit is configured.

  ## Fields

  * `:consumed` - **required** - `integer() | nil`
    Best-effort recorded spend floored to whole USD cents, or null when unavailable.
    Constraints: minimum: 0

  * `:limit` - **required** - `integer()`
    The configured positive limit in USD cents.
    Format: `int64`
    Constraints: minimum: 1, maximum: 4503599627370495
  """
  @type t() :: %{__struct__: __MODULE__, consumed: integer() | nil, limit: integer()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:consumed) => integer() | nil, required(:limit) => integer()}
  defstruct [:consumed, :limit]
end
