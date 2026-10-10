defmodule ExOpenAI.Components.LiveInputAudioAppendEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Send audio to a Live session over its primary WebSocket. WebRTC and SIP sessions send audio over their media transport.

  ## Fields

  * `:audio` - **required** - `String.t()`
    Base64-encoded raw audio in the startup-selected format, without a WAV or other container header. Primary WebSocket only; media transports use their audio track. Audio appends have no acknowledgment. Reflected sideband server events reuse this event type and audio key, with no timestamps or event_id; their audio is always mono PCM16LE at 24 kHz.
    Constraints: minLength: 1

  * `:event_id` - **optional** - `String.t() | nil`

  * `:type` - **required** - `:"session.input_audio.append"`
    The Live client event type. Always `session.input_audio.append`.
    Allowed values: `"session.input_audio.append"`
    Default: `"session.input_audio.append"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          audio: String.t(),
          event_id: (String.t() | nil) | nil,
          type: :"session.input_audio.append"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:audio) => String.t(),
              optional(:event_id) => String.t() | nil,
              required(:type) => :"session.input_audio.append" | String.t()
            }
  defstruct [:audio, :event_id, :type]
end
