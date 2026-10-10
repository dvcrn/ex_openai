defmodule ExOpenAI.Components.LiveWebRTCTransport do
  use ExOpenAI.Jason

  @moduledoc """
  WebRTC transport carrying the offer SDP in a creation request or answer SDP in its response.

  ## Fields

  * `:sdp` - **required** - `String.t()`
    Session Description Protocol message for the WebRTC connection.
    Constraints: minLength: 1

  * `:type` - **required** - `:webrtc`
    The transport used for the Live session. Always `webrtc`.
    Allowed values: `"webrtc"`
  """
  @type t() :: %{__struct__: __MODULE__, sdp: String.t(), type: :webrtc}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:sdp) => String.t(), required(:type) => :webrtc | String.t()}
  defstruct [:sdp, :type]
end
