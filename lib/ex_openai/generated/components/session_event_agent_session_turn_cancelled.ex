defmodule ExOpenAI.Components.SessionEventAgentSessionTurnCancelled do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a turn is cancelled.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:turn` - **required** - `ExOpenAI.Components.TurnResource.t()`
    The cancelled turn.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn associated with the event.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.session.turn.cancelled"`
    The type of the object. Always `agent.session.turn.cancelled`.
    Allowed values: `"agent.session.turn.cancelled"`
    Default: `"agent.session.turn.cancelled"`

  * `:usage` - **required** - `ExOpenAI.Components.TokenUsageResource.t() | nil`
    Token usage by the root agent during the turn, when available.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          session_id: String.t(),
          turn: ExOpenAI.Components.TurnResource.t(),
          turn_id: String.t(),
          type: :"agent.session.turn.cancelled",
          usage: ExOpenAI.Components.TokenUsageResource.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:session_id) => String.t(),
              required(:turn) => ExOpenAI.Components.TurnResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :"agent.session.turn.cancelled" | String.t(),
              required(:usage) => ExOpenAI.Components.TokenUsageResource.input() | nil
            }
  defstruct [:event_id, :session_id, :turn, :turn_id, :type, :usage]
end
