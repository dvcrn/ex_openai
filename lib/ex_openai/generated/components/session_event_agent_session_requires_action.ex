defmodule ExOpenAI.Components.SessionEventAgentSessionRequiresAction do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a session is waiting for one or more required actions.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:session` - **required** - `ExOpenAI.Components.SessionResource.t()`
    The session and its current required actions.

  * `:type` - **required** - `:"agent.session.requires_action"`
    The type of the object. Always `agent.session.requires_action`.
    Allowed values: `"agent.session.requires_action"`
    Default: `"agent.session.requires_action"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          session: ExOpenAI.Components.SessionResource.t(),
          type: :"agent.session.requires_action"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:session) => ExOpenAI.Components.SessionResource.input(),
              required(:type) => :"agent.session.requires_action" | String.t()
            }
  defstruct [:event_id, :session, :type]
end
