defmodule ExOpenAI.Components.SessionEventAgentSessionCreated do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a session is created.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:session` - **required** - `ExOpenAI.Components.SessionResource.t()`
    The session that was created.

  * `:type` - **required** - `:"agent.session.created"`
    The type of the object. Always `agent.session.created`.
    Allowed values: `"agent.session.created"`
    Default: `"agent.session.created"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          session: ExOpenAI.Components.SessionResource.t(),
          type: :"agent.session.created"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:session) => ExOpenAI.Components.SessionResource.input(),
              required(:type) => :"agent.session.created" | String.t()
            }
  defstruct [:event_id, :session, :type]
end
