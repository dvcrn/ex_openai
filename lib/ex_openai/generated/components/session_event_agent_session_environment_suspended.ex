defmodule ExOpenAI.Components.SessionEventAgentSessionEnvironmentSuspended do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted after an idle hosted session environment is checkpointed and stopped.

  ## Fields

  * `:environment` - **required** - `ExOpenAI.Components.SessionEnvironmentStateResource.t()`
    The current environment state.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t() | nil`
    The ID of the turn associated with the event, when applicable.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.session.environment.suspended"`
    The type of the object. Always `agent.session.environment.suspended`.
    Allowed values: `"agent.session.environment.suspended"`
    Default: `"agent.session.environment.suspended"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          environment: ExOpenAI.Components.SessionEnvironmentStateResource.t(),
          event_id: String.t(),
          session_id: String.t(),
          turn_id: String.t() | nil,
          type: :"agent.session.environment.suspended"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:environment) =>
                ExOpenAI.Components.SessionEnvironmentStateResource.input(),
              required(:event_id) => String.t(),
              required(:session_id) => String.t(),
              required(:turn_id) => String.t() | nil,
              required(:type) => :"agent.session.environment.suspended" | String.t()
            }
  defstruct [:environment, :event_id, :session_id, :turn_id, :type]
end
