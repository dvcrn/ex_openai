defmodule ExOpenAI.Components.SessionEventAgentSessionTurnOutputTextDelta do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when text is appended to an output text content part.

  ## Fields

  * `:content_index` - **required** - `integer()`
    The index of the content part in the message.
    Format: `int64`
    Constraints: minimum: 0, maximum: 4294967295

  * `:delta` - **required** - `String.t()`
    The text that was appended.
    Constraints: minLength: 0

  * `:event_id` - **required** - `String.t()`
    The unique ID of the event.
    Constraints: minLength: 0

  * `:item_id` - **required** - `String.t()`
    The ID of the message item.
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

  * `:type` - **required** - `:"agent.session.turn.output_text.delta"`
    The type of the object. Always `agent.session.turn.output_text.delta`.
    Allowed values: `"agent.session.turn.output_text.delta"`
    Default: `"agent.session.turn.output_text.delta"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content_index: integer(),
          delta: String.t(),
          event_id: String.t(),
          item_id: String.t(),
          output_index: integer(),
          session_id: String.t(),
          turn_id: String.t() | nil,
          type: :"agent.session.turn.output_text.delta"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content_index) => integer(),
              required(:delta) => String.t(),
              required(:event_id) => String.t(),
              required(:item_id) => String.t(),
              required(:output_index) => integer(),
              required(:session_id) => String.t(),
              required(:turn_id) => String.t() | nil,
              required(:type) => :"agent.session.turn.output_text.delta" | String.t()
            }
  defstruct [
    :content_index,
    :delta,
    :event_id,
    :item_id,
    :output_index,
    :session_id,
    :turn_id,
    :type
  ]
end
