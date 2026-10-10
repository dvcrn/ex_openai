defmodule ExOpenAI.Components.LiveSessionAudioFormatPCMAParam do
  use ExOpenAI.Jason

  @moduledoc """
  Raw, mono G.711 A-law audio for a Live WebSocket connection.

  ## Fields

  * `:rate` - **required** - `integer()`
    Audio sample rate in hertz. G.711 audio uses 8000 Hz.
    Constraints: minimum: 8000, maximum: 8000

  * `:type` - **required** - `:"audio/pcma"`
    The audio encoding. Always `audio/pcma`.
    Allowed values: `"audio/pcma"`
    Default: `"audio/pcma"`
  """
  @type t() :: %{__struct__: __MODULE__, rate: integer(), type: :"audio/pcma"}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:rate) => integer(), required(:type) => :"audio/pcma" | String.t()}
  defstruct [:rate, :type]
end
