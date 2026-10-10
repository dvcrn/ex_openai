defmodule ExOpenAI.Components.SessionEventAgentSessionTurnContentPartAdded do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when an output text content part is added.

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

  * `:part` - **required** - `ExOpenAI.Components.OutputTextResource.t()`
    The initial content part.

  * `:session_id` - **required** - `String.t()`
    The ID of the session associated with the event.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t() | nil`
    The ID of the turn associated with the event, when applicable.
    Constraints: minLength: 0

  * `:type` - **required** - `:"agent.session.turn.content_part.added"`
    The type of the object. Always `agent.session.turn.content_part.added`.
    Allowed values: `"agent.session.turn.content_part.added"`
    Default: `"agent.session.turn.content_part.added"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content_index: integer(),
          event_id: String.t(),
          item_id: String.t(),
          output_index: integer(),
          part: ExOpenAI.Components.OutputTextResource.t(),
          session_id: String.t(),
          turn_id: String.t() | nil,
          type: :"agent.session.turn.content_part.added"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content_index) => integer(),
              required(:event_id) => String.t(),
              required(:item_id) => String.t(),
              required(:output_index) => integer(),
              required(:part) => ExOpenAI.Components.OutputTextResource.input(),
              required(:session_id) => String.t(),
              required(:turn_id) => String.t() | nil,
              required(:type) => :"agent.session.turn.content_part.added" | String.t()
            }
  defstruct [
    :content_index,
    :event_id,
    :item_id,
    :output_index,
    :part,
    :session_id,
    :turn_id,
    :type
  ]
end
