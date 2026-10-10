defmodule ExOpenAI.Components.LiveSessionAudioFormatPCMParam do
  use ExOpenAI.Jason

  @moduledoc """
  Raw, mono 16-bit little-endian PCM audio for a Live WebSocket connection.

  ## Fields

  * `:rate` - **required** - `integer()`
    Audio sample rate in hertz. Live WebSocket PCM audio supports 16000 or 24000 Hz.
    Allowed values: `16000`, `24000`
    Constraints: minimum: 16000, maximum: 24000

  * `:type` - **required** - `:"audio/pcm"`
    The audio encoding. Always `audio/pcm`.
    Allowed values: `"audio/pcm"`
    Default: `"audio/pcm"`
  """
  @type t() :: %{__struct__: __MODULE__, rate: integer(), type: :"audio/pcm"}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:rate) => integer(), required(:type) => :"audio/pcm" | String.t()}
  defstruct [:rate, :type]
end
