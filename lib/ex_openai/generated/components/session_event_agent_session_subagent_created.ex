defmodule ExOpenAI.Components.SessionEventAgentSessionSubagentCreated do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a subagent is created.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:subagent` - **required** - `ExOpenAI.Components.SubagentResource.t()`
    The subagent that was created.

  * `:type` - **required** - `:"agent.session.subagent.created"`
    The type of the object. Always `agent.session.subagent.created`.
    Allowed values: `"agent.session.subagent.created"`
    Default: `"agent.session.subagent.created"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          subagent: ExOpenAI.Components.SubagentResource.t(),
          type: :"agent.session.subagent.created"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:subagent) => ExOpenAI.Components.SubagentResource.input(),
              required(:type) => :"agent.session.subagent.created" | String.t()
            }
  defstruct [:event_id, :subagent, :type]
end
