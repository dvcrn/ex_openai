defmodule ExOpenAI.Components.CreateSubagentCallItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A request to spawn a subagent.

  ## Fields

  * `:agent_id` - **required** - `String.t()`
    The ID of the agent that requested the subagent.
    Constraints: minLength: 0

  * `:content` - **required** - `list(ExOpenAI.Components.AgentContentResource.t())`
    The task given to the spawned agent.
    Constraints: minItems: 0, maxItems: 2000

  * `:id` - **required** - `String.t()`
    The ID of the tool call item.
    Constraints: minLength: 0

  * `:model` - **required** - `String.t() | nil`
    The model requested for the spawned agent.
    Constraints: minLength: 0

  * `:reasoning_effort` - **required** - `String.t() | nil`
    The reasoning effort requested for the spawned agent.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.FunctionCallStatusResource.t()`
    The status of the tool call.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:create_subagent_call`
    The item type. Always `create_subagent_call`.
    Allowed values: `"create_subagent_call"`
    Default: `"create_subagent_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent_id: String.t(),
          content: list(ExOpenAI.Components.AgentContentResource.t()),
          id: String.t(),
          model: String.t() | nil,
          reasoning_effort: String.t() | nil,
          status: ExOpenAI.Components.FunctionCallStatusResource.t(),
          turn_id: String.t(),
          type: :create_subagent_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:agent_id) => String.t(),
              required(:content) => list(ExOpenAI.Components.AgentContentResource.input()),
              required(:id) => String.t(),
              required(:model) => String.t() | nil,
              required(:reasoning_effort) => String.t() | nil,
              required(:status) => ExOpenAI.Components.FunctionCallStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :create_subagent_call | String.t()
            }
  defstruct [:agent_id, :content, :id, :model, :reasoning_effort, :status, :turn_id, :type]
end
