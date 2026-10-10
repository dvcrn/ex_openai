defmodule ExOpenAI.Components.LiveInputAudioMuteParam do
  use ExOpenAI.Jason

  @moduledoc """
  Mute audio input to the Live model without closing the session. The server acknowledges with `session.input_audio.muted`.

  ## Fields

  * `:event_id` - **optional** - `String.t() | nil`

  * `:type` - **required** - `:"session.input_audio.mute"`
    The Live client event type. Always `session.input_audio.mute`.
    Allowed values: `"session.input_audio.mute"`
    Default: `"session.input_audio.mute"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: (String.t() | nil) | nil,
          type: :"session.input_audio.mute"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:event_id) => String.t() | nil,
              required(:type) => :"session.input_audio.mute" | String.t()
            }
  defstruct [:event_id, :type]
end
