defmodule ExOpenAI.Components.InterruptSubagentCallItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A request to interrupt a subagent's current turn. The subagent remains available.

  ## Fields

  * `:id` - **required** - `String.t()`
    The ID of the tool call item.
    Constraints: minLength: 0

  * `:recipient_agent_id` - **required** - `String.t()`
    The ID of the agent to interrupt.
    Constraints: minLength: 0

  * `:sender_agent_id` - **required** - `String.t()`
    The ID of the agent requesting the interrupt.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.FunctionCallStatusResource.t()`
    The status of the tool call.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:interrupt_subagent_call`
    The item type. Always `interrupt_subagent_call`.
    Allowed values: `"interrupt_subagent_call"`
    Default: `"interrupt_subagent_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          id: String.t(),
          recipient_agent_id: String.t(),
          sender_agent_id: String.t(),
          status: ExOpenAI.Components.FunctionCallStatusResource.t(),
          turn_id: String.t(),
          type: :interrupt_subagent_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:id) => String.t(),
              required(:recipient_agent_id) => String.t(),
              required(:sender_agent_id) => String.t(),
              required(:status) => ExOpenAI.Components.FunctionCallStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :interrupt_subagent_call | String.t()
            }
  defstruct [:id, :recipient_agent_id, :sender_agent_id, :status, :turn_id, :type]
end
