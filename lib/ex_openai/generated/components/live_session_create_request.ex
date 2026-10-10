defmodule ExOpenAI.Components.LiveSessionCreateRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Create a Live session with a WebRTC SDP offer or place an outbound SIP call. Follow the [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting) before choosing frontend and backend instructions. The request starts the session; do not send session.start again on the data channel or sideband.

  ## Fields

  * `:session` - **required** - `ExOpenAI.Components.LiveMediaSessionCreateParams.t()`
    Startup configuration for the Live session.

  * `:transport` - **required** - `ExOpenAI.Components.LiveWebRTCTransport.t() | ExOpenAI.Components.LiveSIPTransport.t()`
    WebRTC transport with an SDP offer, or SIP transport with a destination and per-call trunk credentials.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          session: ExOpenAI.Components.LiveMediaSessionCreateParams.t(),
          transport:
            ExOpenAI.Components.LiveWebRTCTransport.t() | ExOpenAI.Components.LiveSIPTransport.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:session) => ExOpenAI.Components.LiveMediaSessionCreateParams.input(),
              required(:transport) =>
                ExOpenAI.Components.LiveWebRTCTransport.input()
                | ExOpenAI.Components.LiveSIPTransport.input()
            }
  defstruct [:session, :transport]
end
