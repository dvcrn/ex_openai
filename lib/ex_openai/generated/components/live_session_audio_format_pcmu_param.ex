defmodule ExOpenAI.Components.LiveSessionAudioFormatPCMUParam do
  use ExOpenAI.Jason

  @moduledoc """
  Raw, mono G.711 μ-law audio for a Live WebSocket connection.

  ## Fields

  * `:rate` - **required** - `integer()`
    Audio sample rate in hertz. G.711 audio uses 8000 Hz.
    Constraints: minimum: 8000, maximum: 8000

  * `:type` - **required** - `:"audio/pcmu"`
    The audio encoding. Always `audio/pcmu`.
    Allowed values: `"audio/pcmu"`
    Default: `"audio/pcmu"`
  """
  @type t() :: %{__struct__: __MODULE__, rate: integer(), type: :"audio/pcmu"}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:rate) => integer(), required(:type) => :"audio/pcmu" | String.t()}
  defstruct [:rate, :type]
end
