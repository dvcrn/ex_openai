defmodule ExOpenAI.Components.SessionEventAgentSessionInProgress do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a session starts processing a turn.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:session` - **required** - `ExOpenAI.Components.SessionResource.t()`
    The session that started processing.

  * `:type` - **required** - `:"agent.session.in_progress"`
    The type of the object. Always `agent.session.in_progress`.
    Allowed values: `"agent.session.in_progress"`
    Default: `"agent.session.in_progress"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          session: ExOpenAI.Components.SessionResource.t(),
          type: :"agent.session.in_progress"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:session) => ExOpenAI.Components.SessionResource.input(),
              required(:type) => :"agent.session.in_progress" | String.t()
            }
  defstruct [:event_id, :session, :type]
end
