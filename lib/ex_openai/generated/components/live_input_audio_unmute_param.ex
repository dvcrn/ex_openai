defmodule ExOpenAI.Components.LiveInputAudioUnmuteParam do
  use ExOpenAI.Jason

  @moduledoc """
  Resume audio input to a Live model after muting it. The server acknowledges with `session.input_audio.unmuted`.

  ## Fields

  * `:event_id` - **optional** - `String.t() | nil`

  * `:type` - **required** - `:"session.input_audio.unmute"`
    The Live client event type. Always `session.input_audio.unmute`.
    Allowed values: `"session.input_audio.unmute"`
    Default: `"session.input_audio.unmute"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: (String.t() | nil) | nil,
          type: :"session.input_audio.unmute"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:event_id) => String.t() | nil,
              required(:type) => :"session.input_audio.unmute" | String.t()
            }
  defstruct [:event_id, :type]
end
