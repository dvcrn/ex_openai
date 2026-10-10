defmodule ExOpenAI.Components.SendSubagentInputCallItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A request to send input to another agent.

  ## Fields

  * `:content` - **required** - `list(ExOpenAI.Components.AgentContentResource.t())`
    The input sent to the receiving agent.
    Constraints: minItems: 0, maxItems: 2000

  * `:id` - **required** - `String.t()`
    The ID of the tool call item.
    Constraints: minLength: 0

  * `:recipient_agent_id` - **required** - `String.t()`
    The ID of the agent receiving the input.
    Constraints: minLength: 0

  * `:sender_agent_id` - **required** - `String.t()`
    The ID of the agent sending the input.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.FunctionCallStatusResource.t()`
    The status of the tool call.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:send_subagent_input_call`
    The item type. Always `send_subagent_input_call`.
    Allowed values: `"send_subagent_input_call"`
    Default: `"send_subagent_input_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content: list(ExOpenAI.Components.AgentContentResource.t()),
          id: String.t(),
          recipient_agent_id: String.t(),
          sender_agent_id: String.t(),
          status: ExOpenAI.Components.FunctionCallStatusResource.t(),
          turn_id: String.t(),
          type: :send_subagent_input_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) => list(ExOpenAI.Components.AgentContentResource.input()),
              required(:id) => String.t(),
              required(:recipient_agent_id) => String.t(),
              required(:sender_agent_id) => String.t(),
              required(:status) => ExOpenAI.Components.FunctionCallStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :send_subagent_input_call | String.t()
            }
  defstruct [:content, :id, :recipient_agent_id, :sender_agent_id, :status, :turn_id, :type]
end
