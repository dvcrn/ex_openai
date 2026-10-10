defmodule ExOpenAI.Components.SessionEventAgentSessionTurnOutputTextDone do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when an output text content part is complete.

  ## Fields

  * `:content_index` - **required** - `integer()`
    The index of the content part in the message.
    Format: `int64`
    Constraints: minimum: 0, maximum: 4294967295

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

  * `:text` - **required** - `String.t()`
    The complete output text.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t() | nil`
    The ID of the turn associated with the event, when applicable.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.session.turn.output_text.done"`
    The type of the object. Always `agent.session.turn.output_text.done`.
    Allowed values: `"agent.session.turn.output_text.done"`
    Default: `"agent.session.turn.output_text.done"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content_index: integer(),
          event_id: String.t(),
          item_id: String.t(),
          output_index: integer(),
          session_id: String.t(),
          text: String.t(),
          turn_id: String.t() | nil,
          type: :"agent.session.turn.output_text.done"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content_index) => integer(),
              required(:event_id) => String.t(),
              required(:item_id) => String.t(),
              required(:output_index) => integer(),
              required(:session_id) => String.t(),
              required(:text) => String.t(),
              required(:turn_id) => String.t() | nil,
              required(:type) => :"agent.session.turn.output_text.done" | String.t()
            }
  defstruct [
    :content_index,
    :event_id,
    :item_id,
    :output_index,
    :session_id,
    :text,
    :turn_id,
    :type
  ]
end
