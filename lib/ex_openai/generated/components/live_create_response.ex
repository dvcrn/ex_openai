defmodule ExOpenAI.Components.LiveCreateResponse do
  use ExOpenAI.Jason

  @moduledoc """
  The created Live session identifier and WebRTC answer. Apply transport.sdp as the peer's remote answer and wait for session.started on the data channel before sending commands.

  ## Fields

  * `:session` - **required** - `%{required(:id) => String.t()}`
    The newly created Live session. Use its ID for session controls and sideband connections.

  * `:transport` - **required** - `ExOpenAI.Components.LiveWebRTCTransport.t()`
    WebRTC transport with the SDP answer.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          session: %{required(:id) => String.t()},
          transport: ExOpenAI.Components.LiveWebRTCTransport.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:session) => %{required(:id) => String.t()},
              required(:transport) => ExOpenAI.Components.LiveWebRTCTransport.input()
            }
  defstruct [:session, :transport]
end
