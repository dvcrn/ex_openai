defmodule ExOpenAI.Components.SessionEventAgentSessionIdle do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a session becomes idle.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:session` - **required** - `ExOpenAI.Components.SessionResource.t()`
    The session that became idle.

  * `:type` - **required** - `:"agent.session.idle"`
    The type of the object. Always `agent.session.idle`.
    Allowed values: `"agent.session.idle"`
    Default: `"agent.session.idle"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          session: ExOpenAI.Components.SessionResource.t(),
          type: :"agent.session.idle"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:session) => ExOpenAI.Components.SessionResource.input(),
              required(:type) => :"agent.session.idle" | String.t()
            }
  defstruct [:event_id, :session, :type]
end
