defmodule ExOpenAI.Components.CreateSessionEventsParams do
  use ExOpenAI.Jason

  @moduledoc """
  Input events submitted to an existing session.

  ## Fields

  * `:events` - **required** - `list(ExOpenAI.Components.SessionInputParam.t())`
    The input events to submit to the session.
    Constraints: minItems: 0, maxItems: 16384
  """
  @type t() :: %{__struct__: __MODULE__, events: list(ExOpenAI.Components.SessionInputParam.t())}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:events) => list(ExOpenAI.Components.SessionInputParam.input())}
  defstruct [:events]
end
