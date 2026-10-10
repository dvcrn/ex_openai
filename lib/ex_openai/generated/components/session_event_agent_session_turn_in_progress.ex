defmodule ExOpenAI.Components.SessionEventAgentSessionTurnInProgress do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a turn starts running.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:turn` - **required** - `ExOpenAI.Components.TurnResource.t()`
    The turn at the time it started running.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn associated with the event.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.session.turn.in_progress"`
    The type of the object. Always `agent.session.turn.in_progress`.
    Allowed values: `"agent.session.turn.in_progress"`
    Default: `"agent.session.turn.in_progress"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          session_id: String.t(),
          turn: ExOpenAI.Components.TurnResource.t(),
          turn_id: String.t(),
          type: :"agent.session.turn.in_progress"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:session_id) => String.t(),
              required(:turn) => ExOpenAI.Components.TurnResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :"agent.session.turn.in_progress" | String.t()
            }
  defstruct [:event_id, :session_id, :turn, :turn_id, :type]
end
