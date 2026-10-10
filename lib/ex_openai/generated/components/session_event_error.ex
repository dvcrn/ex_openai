defmodule ExOpenAI.Components.SessionEventError do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a turn or session fails.

  ## Fields

  * `:error` - **required** - `ExOpenAI.Components.SessionErrorResource.t()`
    The error that occurred.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:type` - **required** - `:error`
    The type of the object. Always `error`.
    Allowed values: `"error"`
    Default: `"error"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          error: ExOpenAI.Components.SessionErrorResource.t(),
          event_id: String.t(),
          session_id: String.t(),
          type: :error
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:error) => ExOpenAI.Components.SessionErrorResource.input(),
              required(:event_id) => String.t(),
              required(:session_id) => String.t(),
              required(:type) => :error | String.t()
            }
  defstruct [:error, :event_id, :session_id, :type]
end
