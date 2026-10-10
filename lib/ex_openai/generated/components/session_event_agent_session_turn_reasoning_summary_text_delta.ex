defmodule ExOpenAI.Components.SessionEventAgentSessionTurnReasoningSummaryTextDelta do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when text is appended to a reasoning summary.

  ## Fields

  * `:delta` - **required** - `String.t()`
    The summary text that was appended.
    Constraints: minLength: 0

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:item_id` - **required** - `String.t()`
    The ID of the reasoning item.
    Constraints: minLength: 0

  * `:output_index` - **required** - `integer()`
    The index of the item in the turn output.
    Format: `int64`
    Constraints: minimum: 0, maximum: 4294967295

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:summary_index` - **required** - `integer()`
    The index of the summary content part.
    Format: `int64`
    Constraints: minimum: 0, maximum: 4294967295

  * `:turn_id` - **required** - `String.t() | nil`
    The ID of the turn associated with the event, when applicable.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.session.turn.reasoning_summary_text.delta"`
    The type of the object. Always `agent.session.turn.reasoning_summary_text.delta`.
    Allowed values: `"agent.session.turn.reasoning_summary_text.delta"`
    Default: `"agent.session.turn.reasoning_summary_text.delta"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          delta: String.t(),
          event_id: String.t(),
          item_id: String.t(),
          output_index: integer(),
          session_id: String.t(),
          summary_index: integer(),
          turn_id: String.t() | nil,
          type: :"agent.session.turn.reasoning_summary_text.delta"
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
              required(:summary_index) => integer(),
              required(:turn_id) => String.t() | nil,
              required(:type) => :"agent.session.turn.reasoning_summary_text.delta" | String.t()
            }
  defstruct [
    :delta,
    :event_id,
    :item_id,
    :output_index,
    :session_id,
    :summary_index,
    :turn_id,
    :type
  ]
end
