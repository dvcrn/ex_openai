defmodule ExOpenAI.Components.SessionEventAgentSessionTurnCreated do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a turn is created.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:turn` - **required** - `ExOpenAI.Components.TurnResource.t()`
    The turn at the time it was created.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn associated with the event.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.session.turn.created"`
    The type of the object. Always `agent.session.turn.created`.
    Allowed values: `"agent.session.turn.created"`
    Default: `"agent.session.turn.created"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          session_id: String.t(),
          turn: ExOpenAI.Components.TurnResource.t(),
          turn_id: String.t(),
          type: :"agent.session.turn.created"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:session_id) => String.t(),
              required(:turn) => ExOpenAI.Components.TurnResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :"agent.session.turn.created" | String.t()
            }
  defstruct [:event_id, :session_id, :turn, :turn_id, :type]
end
