defmodule ExOpenAI.Components.SessionEventAgentSessionEnvironmentDisconnected do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a session environment disconnects.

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

  * `:type` - **required** - `:"agent.session.environment.disconnected"`
    The type of the object. Always `agent.session.environment.disconnected`.
    Allowed values: `"agent.session.environment.disconnected"`
    Default: `"agent.session.environment.disconnected"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          environment: ExOpenAI.Components.SessionEnvironmentStateResource.t(),
          event_id: String.t(),
          session_id: String.t(),
          turn_id: String.t() | nil,
          type: :"agent.session.environment.disconnected"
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
              required(:type) => :"agent.session.environment.disconnected" | String.t()
            }
  defstruct [:environment, :event_id, :session_id, :turn_id, :type]
end
