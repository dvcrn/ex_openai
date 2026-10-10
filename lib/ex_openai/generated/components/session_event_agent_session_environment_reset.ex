defmodule ExOpenAI.Components.SessionEventAgentSessionEnvironmentReset do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted after a hosted sandbox is replaced. Conversation history survives; changes to the previous sandbox's files and processes do not.

  ## Fields

  * `:environment_id` - **required** - `String.t()`
    The stable environment ID, retained across sandbox replacements.
    Constraints: minLength: 0

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:reset_count` - **required** - `integer()`
    Monotonically increasing reset number. Repeated notifications share this number.
    Format: `int64`
    Constraints: minimum: 0

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t() | nil`
    The associated turn, when applicable.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.session.environment.reset"`
    The type of the object. Always `agent.session.environment.reset`.
    Allowed values: `"agent.session.environment.reset"`
    Default: `"agent.session.environment.reset"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          environment_id: String.t(),
          event_id: String.t(),
          reset_count: integer(),
          session_id: String.t(),
          turn_id: String.t() | nil,
          type: :"agent.session.environment.reset"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:environment_id) => String.t(),
              required(:event_id) => String.t(),
              required(:reset_count) => integer(),
              required(:session_id) => String.t(),
              required(:turn_id) => String.t() | nil,
              required(:type) => :"agent.session.environment.reset" | String.t()
            }
  defstruct [:environment_id, :event_id, :reset_count, :session_id, :turn_id, :type]
end
