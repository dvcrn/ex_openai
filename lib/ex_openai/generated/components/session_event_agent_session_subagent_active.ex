defmodule ExOpenAI.Components.SessionEventAgentSessionSubagentActive do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a closed subagent successfully resumes.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:subagent` - **required** - `ExOpenAI.Components.SubagentResource.t()`
    The subagent that resumed.

  * `:type` - **required** - `:"agent.session.subagent.active"`
    The type of the object. Always `agent.session.subagent.active`.
    Allowed values: `"agent.session.subagent.active"`
    Default: `"agent.session.subagent.active"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          subagent: ExOpenAI.Components.SubagentResource.t(),
          type: :"agent.session.subagent.active"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:subagent) => ExOpenAI.Components.SubagentResource.input(),
              required(:type) => :"agent.session.subagent.active" | String.t()
            }
  defstruct [:event_id, :subagent, :type]
end
