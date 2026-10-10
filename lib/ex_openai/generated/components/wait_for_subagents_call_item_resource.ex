defmodule ExOpenAI.Components.WaitForSubagentsCallItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A request to wait for one or more subagents.

  ## Fields

  * `:id` - **required** - `String.t()`
    The ID of the tool call item.
    Constraints: minLength: 0

  * `:recipient_agent_ids` - **required** - `list(String.t())`
    The IDs of the agents to wait for.
    Constraints: minItems: 0, maxItems: 2000

  * `:sender_agent_id` - **required** - `String.t()`
    The ID of the agent waiting for results.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.FunctionCallStatusResource.t()`
    The status of the tool call.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:wait_for_subagents_call`
    The item type. Always `wait_for_subagents_call`.
    Allowed values: `"wait_for_subagents_call"`
    Default: `"wait_for_subagents_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          id: String.t(),
          recipient_agent_ids: list(String.t()),
          sender_agent_id: String.t(),
          status: ExOpenAI.Components.FunctionCallStatusResource.t(),
          turn_id: String.t(),
          type: :wait_for_subagents_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:id) => String.t(),
              required(:recipient_agent_ids) => list(String.t()),
              required(:sender_agent_id) => String.t(),
              required(:status) => ExOpenAI.Components.FunctionCallStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :wait_for_subagents_call | String.t()
            }
  defstruct [:id, :recipient_agent_ids, :sender_agent_id, :status, :turn_id, :type]
end
