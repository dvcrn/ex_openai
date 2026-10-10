defmodule ExOpenAI.Components.LiveInstructionsAppended do
  use ExOpenAI.Jason

  @moduledoc """
  Returned when a session.instructions.append command is accepted into the Live session timeline. Acknowledges the appended instructions without guaranteeing that the model has acted on them.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:end_ms` - **required** - `integer()`
    The end of this event on the Live session timeline, in milliseconds from the beginning of the session. For appended context, this can equal start_ms.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:start_ms` - **required** - `integer()`
    The start of this event on the Live session timeline, in milliseconds from the beginning of the session.

  * `:type` - **required** - `:"session.instructions.appended"`
    The event type, always `session.instructions.appended`.
    Allowed values: `"session.instructions.appended"`
    Default: `"session.instructions.appended"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          end_ms: integer(),
          event_id: String.t(),
          start_ms: integer(),
          type: :"session.instructions.appended"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:end_ms) => integer(),
              required(:event_id) => String.t(),
              required(:start_ms) => integer(),
              required(:type) => :"session.instructions.appended" | String.t()
            }
  defstruct [:client_event_id, :end_ms, :event_id, :start_ms, :type]
end
