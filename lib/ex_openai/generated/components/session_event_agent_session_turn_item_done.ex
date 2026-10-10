defmodule ExOpenAI.Components.SessionEventAgentSessionTurnItemDone do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when an output item is complete.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:item` - **required** - `ExOpenAI.Components.AgentOutputItemResource.t()`
    The completed output item.

  * `:output_index` - **required** - `integer()`
    The index of the output item in the turn output.
    Format: `int64`
    Constraints: minimum: 0, maximum: 4294967295

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t() | nil`
    The ID of the turn associated with the event, when applicable.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.session.turn.item.done"`
    The type of the object. Always `agent.session.turn.item.done`.
    Allowed values: `"agent.session.turn.item.done"`
    Default: `"agent.session.turn.item.done"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          item: ExOpenAI.Components.AgentOutputItemResource.t(),
          output_index: integer(),
          session_id: String.t(),
          turn_id: String.t() | nil,
          type: :"agent.session.turn.item.done"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:item) => ExOpenAI.Components.AgentOutputItemResource.input(),
              required(:output_index) => integer(),
              required(:session_id) => String.t(),
              required(:turn_id) => String.t() | nil,
              required(:type) => :"agent.session.turn.item.done" | String.t()
            }
  defstruct [:event_id, :item, :output_index, :session_id, :turn_id, :type]
end
