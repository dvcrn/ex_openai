defmodule ExOpenAI.Components.SubagentResource do
  use ExOpenAI.Jason

  @moduledoc """
  A subagent created within a session.

  ## Fields

  * `:closed_at` - **required** - `integer() | nil`
    The Unix timestamp, in seconds, when the subagent was closed. Null while active, including after resume.
    Format: `int64`

  * `:id` - **required** - `String.t()`
    The ID of the subagent.
    Constraints: minLength: 0

  * `:instructions` - **required** - `list(ExOpenAI.Components.AgentContentResource.t()) | nil`
    Initial task content, or null when unavailable. Text may contain placeholders for images or audio when only a preview is available.
    Constraints: minItems: 0, maxItems: 2000

  * `:name` - **required** - `String.t() | nil`
    The runner-assigned nickname, or null when unavailable.
    Constraints: minLength: 0

  * `:object` - **required** - `ExOpenAI.Components.SubagentObjectResource.t()`
    The object type. Always `agent.session.subagent`.

  * `:opened_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the subagent was first opened. Resuming does not change it.
    Format: `int64`

  * `:parent_agent_id` - **required** - `String.t()`
    The ID of the agent that created this subagent.
    Constraints: minLength: 0

  * `:session_id` - **required** - `String.t()`
    The ID of the session that owns the subagent.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.SubagentStatusResource.t()`
    The current status of the subagent.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          closed_at: integer() | nil,
          id: String.t(),
          instructions: list(ExOpenAI.Components.AgentContentResource.t()) | nil,
          name: String.t() | nil,
          object: ExOpenAI.Components.SubagentObjectResource.t(),
          opened_at: integer(),
          parent_agent_id: String.t(),
          session_id: String.t(),
          status: ExOpenAI.Components.SubagentStatusResource.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:closed_at) => integer() | nil,
              required(:id) => String.t(),
              required(:instructions) =>
                list(ExOpenAI.Components.AgentContentResource.input()) | nil,
              required(:name) => String.t() | nil,
              required(:object) => ExOpenAI.Components.SubagentObjectResource.input(),
              required(:opened_at) => integer(),
              required(:parent_agent_id) => String.t(),
              required(:session_id) => String.t(),
              required(:status) => ExOpenAI.Components.SubagentStatusResource.input()
            }
  defstruct [
    :closed_at,
    :id,
    :instructions,
    :name,
    :object,
    :opened_at,
    :parent_agent_id,
    :session_id,
    :status
  ]
end
