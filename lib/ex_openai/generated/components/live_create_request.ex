defmodule ExOpenAI.Components.LiveCreateRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Create a Live WebRTC session with JSON session configuration and an SDP offer. Follow the [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting) before choosing frontend and backend instructions. The request starts the session; do not send session.start on the data channel.

  ## Fields

  * `:session` - **required** - `ExOpenAI.Components.LiveMediaSessionCreateParams.t()`
    Startup configuration for the Live session.

  * `:transport` - **required** - `ExOpenAI.Components.LiveWebRTCTransport.t()`
    WebRTC transport with the browser's SDP offer.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          session: ExOpenAI.Components.LiveMediaSessionCreateParams.t(),
          transport: ExOpenAI.Components.LiveWebRTCTransport.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:session) => ExOpenAI.Components.LiveMediaSessionCreateParams.input(),
              required(:transport) => ExOpenAI.Components.LiveWebRTCTransport.input()
            }
  defstruct [:session, :transport]
end
