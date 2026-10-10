defmodule ExOpenAI.Components.LiveForkAudioParam do
  use ExOpenAI.Jason

  @moduledoc """
  Audio format for the new WebSocket connection to a forked Live session. The stored voice is preserved.

  ## Fields

  * `:format` - **optional** - `ExOpenAI.Components.LiveAudioFormat.t()`
    Audio encoding and sample rate for audio sent and received over a Live WebSocket connection. WebRTC and SIP negotiate their media format separately.
  """
  @type t() :: %{__struct__: __MODULE__, format: ExOpenAI.Components.LiveAudioFormat.t() | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{optional(:format) => ExOpenAI.Components.LiveAudioFormat.input()}
  defstruct [:format]
end
