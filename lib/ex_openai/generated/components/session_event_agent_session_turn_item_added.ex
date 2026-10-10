defmodule ExOpenAI.Components.SessionEventAgentSessionTurnItemAdded do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when an item is added to a turn.

  ## Fields

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:item` - **required** - `ExOpenAI.Components.SessionTurnItemResource.t()`
    The item that was added.

  * `:output_index` - **required** - `integer() | nil`
    The index of the item in the turn output, when the item is agent output.
    Format: `int64`
    Constraints: minimum: 0, maximum: 4294967295

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t() | nil`
    The ID of the turn associated with the event, when applicable.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.session.turn.item.added"`
    The type of the object. Always `agent.session.turn.item.added`.
    Allowed values: `"agent.session.turn.item.added"`
    Default: `"agent.session.turn.item.added"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          item: ExOpenAI.Components.SessionTurnItemResource.t(),
          output_index: integer() | nil,
          session_id: String.t(),
          turn_id: String.t() | nil,
          type: :"agent.session.turn.item.added"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:item) => ExOpenAI.Components.SessionTurnItemResource.input(),
              required(:output_index) => integer() | nil,
              required(:session_id) => String.t(),
              required(:turn_id) => String.t() | nil,
              required(:type) => :"agent.session.turn.item.added" | String.t()
            }
  defstruct [:event_id, :item, :output_index, :session_id, :turn_id, :type]
end
