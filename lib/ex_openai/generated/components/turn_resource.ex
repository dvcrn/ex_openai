defmodule ExOpenAI.Components.TurnResource do
  use ExOpenAI.Jason

  @moduledoc """
  The canonical public representation of a session turn.

  ## Fields

  * `:agent_id` - **required** - `String.t()`
    The ID of the agent that ran the turn.
    Constraints: minLength: 0

  * `:completed_at` - **required** - `integer() | nil`
    The Unix timestamp, in seconds, when the turn reached a terminal state.
    Format: `int64`

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, used to order the turn by creation time. Subagent turns use their start time, falling back to completion time or the subagent opening time when the preceding timestamps are unavailable.
    Format: `int64`

  * `:error` - **required** - `ExOpenAI.Components.SessionTurnErrorResource.t() | nil`
    A customer-safe error. Non-null only for a failed turn.

  * `:id` - **required** - `String.t()`
    The ID of the turn.
    Constraints: minLength: 0

  * `:object` - **required** - `ExOpenAI.Components.TurnObjectResource.t()`
    The object type. Always `agent.session.turn`.

  * `:session_id` - **required** - `String.t()`
    The ID of the session that owns the turn.
    Constraints: minLength: 0

  * `:started_at` - **required** - `integer() | nil`
    The Unix timestamp, in seconds, when the turn started.
    Format: `int64`

  * `:status` - **required** - `ExOpenAI.Components.TurnStatusResource.t()`
    The current status of the turn.

  * `:subagent_id` - **required** - `String.t() | nil`
    The ID of the subagent that ran the turn, if applicable.
    Constraints: minLength: 0

  * `:usage` - **required** - `ExOpenAI.Components.TokenUsageResource.t() | nil`
    Best-effort token usage for the turn, or null if unknown. Recorded usage may change.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent_id: String.t(),
          completed_at: integer() | nil,
          created_at: integer(),
          error: ExOpenAI.Components.SessionTurnErrorResource.t() | nil,
          id: String.t(),
          object: ExOpenAI.Components.TurnObjectResource.t(),
          session_id: String.t(),
          started_at: integer() | nil,
          status: ExOpenAI.Components.TurnStatusResource.t(),
          subagent_id: String.t() | nil,
          usage: ExOpenAI.Components.TokenUsageResource.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:agent_id) => String.t(),
              required(:completed_at) => integer() | nil,
              required(:created_at) => integer(),
              required(:error) => ExOpenAI.Components.SessionTurnErrorResource.input() | nil,
              required(:id) => String.t(),
              required(:object) => ExOpenAI.Components.TurnObjectResource.input(),
              required(:session_id) => String.t(),
              required(:started_at) => integer() | nil,
              required(:status) => ExOpenAI.Components.TurnStatusResource.input(),
              required(:subagent_id) => String.t() | nil,
              required(:usage) => ExOpenAI.Components.TokenUsageResource.input() | nil
            }
  defstruct [
    :agent_id,
    :completed_at,
    :created_at,
    :error,
    :id,
    :object,
    :session_id,
    :started_at,
    :status,
    :subagent_id,
    :usage
  ]
end
