defmodule ExOpenAI.Components.SessionEventAgentSessionFailed do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a session fails.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:session` - **required** - `ExOpenAI.Components.SessionResource.t()`
    The failed session.

  * `:type` - **required** - `:"agent.session.failed"`
    The type of the object. Always `agent.session.failed`.
    Allowed values: `"agent.session.failed"`
    Default: `"agent.session.failed"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          session: ExOpenAI.Components.SessionResource.t(),
          type: :"agent.session.failed"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:session) => ExOpenAI.Components.SessionResource.input(),
              required(:type) => :"agent.session.failed" | String.t()
            }
  defstruct [:event_id, :session, :type]
end
