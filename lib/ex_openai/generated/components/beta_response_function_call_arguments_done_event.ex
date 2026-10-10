defmodule ExOpenAI.Components.BetaResponseFunctionCallArgumentsDoneEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when function-call arguments are finalized.

  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.BetaAgentTag.t() | nil`
    The agent that owns this multi-agent streaming event.

  * `:arguments` - **required** - `String.t()`
    The function-call arguments.

  * `:item_id` - **required** - `String.t()`
    The ID of the item.

  * `:output_index` - **required** - `integer()`
    The index of the output item.

  * `:sequence_number` - **required** - `integer()`
    The sequence number of this event.

  * `:type` - **required** - `:"response.function_call_arguments.done"`
    Allowed values: `"response.function_call_arguments.done"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: (ExOpenAI.Components.BetaAgentTag.t() | nil) | nil,
          arguments: String.t(),
          item_id: String.t(),
          output_index: integer(),
          sequence_number: integer(),
          type: :"response.function_call_arguments.done"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
              required(:arguments) => String.t(),
              required(:item_id) => String.t(),
              required(:output_index) => integer(),
              required(:sequence_number) => integer(),
              required(:type) => :"response.function_call_arguments.done" | String.t()
            }
  defstruct [:agent, :arguments, :item_id, :output_index, :sequence_number, :type]
end
