defmodule ExOpenAI.Components.SessionEventAgentOutputCommandExecutionOutputDelta do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when command execution produces an output delta.

  ## Fields

  * `:delta` - **required** - `String.t()`
    The output text that was appended.
    Constraints: minLength: 0

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:item_id` - **required** - `String.t()`
    The ID of the command execution item.
    Constraints: minLength: 0

  * `:output_index` - **required** - `integer()`
    The index of the item in the turn output.
    Format: `int64`
    Constraints: minimum: 0, maximum: 4294967295

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t() | nil`
    The ID of the turn associated with the event, when applicable.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.output.command_execution_output.delta"`
    The type of the object. Always `agent.output.command_execution_output.delta`.
    Allowed values: `"agent.output.command_execution_output.delta"`
    Default: `"agent.output.command_execution_output.delta"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          delta: String.t(),
          event_id: String.t(),
          item_id: String.t(),
          output_index: integer(),
          session_id: String.t(),
          turn_id: String.t() | nil,
          type: :"agent.output.command_execution_output.delta"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:delta) => String.t(),
              required(:event_id) => String.t(),
              required(:item_id) => String.t(),
              required(:output_index) => integer(),
              required(:session_id) => String.t(),
              required(:turn_id) => String.t() | nil,
              required(:type) => :"agent.output.command_execution_output.delta" | String.t()
            }
  defstruct [:delta, :event_id, :item_id, :output_index, :session_id, :turn_id, :type]
end
