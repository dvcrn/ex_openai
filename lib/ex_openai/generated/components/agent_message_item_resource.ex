defmodule ExOpenAI.Components.AgentMessageItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A message exchanged between agent threads.

  ## Fields

  * `:content` - **required** - `list(ExOpenAI.Components.AgentContentResource.t())`
    The content exchanged between the agents.
    Constraints: minItems: 0, maxItems: 2000

  * `:id` - **required** - `String.t()`
    The ID of the message.
    Constraints: minLength: 0

  * `:recipient_agent_id` - **required** - `String.t()`
    The ID or name of the receiving agent.
    Constraints: minLength: 0

  * `:sender_agent_id` - **required** - `String.t()`
    The ID or name of the sending agent.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:agent_message`
    The item type. Always `agent_message`.
    Allowed values: `"agent_message"`
    Default: `"agent_message"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content: list(ExOpenAI.Components.AgentContentResource.t()),
          id: String.t(),
          recipient_agent_id: String.t(),
          sender_agent_id: String.t(),
          turn_id: String.t(),
          type: :agent_message
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) => list(ExOpenAI.Components.AgentContentResource.input()),
              required(:id) => String.t(),
              required(:recipient_agent_id) => String.t(),
              required(:sender_agent_id) => String.t(),
              required(:turn_id) => String.t(),
              required(:type) => :agent_message | String.t()
            }
  defstruct [:content, :id, :recipient_agent_id, :sender_agent_id, :turn_id, :type]
end
