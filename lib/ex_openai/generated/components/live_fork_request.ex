defmodule ExOpenAI.Components.LiveForkRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Fork a stored Live session onto a new WebRTC connection. Omit session or send an empty object to inherit its configuration.

  ## Fields

  * `:session` - **optional** - `ExOpenAI.Components.LiveMediaSessionForkParams.t()`
    Optional configuration overrides for the new Live session. Omit this object or send an empty object to inherit the stored session's settings.

  * `:transport` - **required** - `ExOpenAI.Components.LiveWebRTCTransport.t()`
    WebRTC transport with an SDP offer for the new connection to the forked session.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          session: ExOpenAI.Components.LiveMediaSessionForkParams.t() | nil,
          transport: ExOpenAI.Components.LiveWebRTCTransport.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:session) => ExOpenAI.Components.LiveMediaSessionForkParams.input(),
              required(:transport) => ExOpenAI.Components.LiveWebRTCTransport.input()
            }
  defstruct [:session, :transport]
end
