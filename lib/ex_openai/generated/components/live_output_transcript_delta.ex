defmodule ExOpenAI.Components.LiveOutputTranscriptDelta do
  use ExOpenAI.Jason

  @moduledoc """
  A transcript fragment for assistant output audio in the Live session. Accumulate fragments in delivery order; these events do not define complete turns or include a transcript-done event.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:delta` - **required** - `String.t()`
    The transcript text fragment for the audio in this time range. Append fragments in delivery order to build the transcript.

  * `:end_ms` - **required** - `integer()`
    The end of this event on the Live session timeline, in milliseconds from the beginning of the session. For appended context, this can equal start_ms.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:start_ms` - **required** - `integer()`
    The start of this event on the Live session timeline, in milliseconds from the beginning of the session.

  * `:type` - **required** - `:"session.output_transcript.delta"`
    The event type, always `session.output_transcript.delta`.
    Allowed values: `"session.output_transcript.delta"`
    Default: `"session.output_transcript.delta"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          delta: String.t(),
          end_ms: integer(),
          event_id: String.t(),
          start_ms: integer(),
          type: :"session.output_transcript.delta"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:delta) => String.t(),
              required(:end_ms) => integer(),
              required(:event_id) => String.t(),
              required(:start_ms) => integer(),
              required(:type) => :"session.output_transcript.delta" | String.t()
            }
  defstruct [:client_event_id, :delta, :end_ms, :event_id, :start_ms, :type]
end
