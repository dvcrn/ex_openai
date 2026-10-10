defmodule ExOpenAI.Components.LiveSessionCreateResponse do
  use ExOpenAI.Jason

  @moduledoc """
  The created Live session and its transport. WebRTC creation returns 201 Created with an SDP answer. Outbound SIP creation returns 201 Created after initialization, before the callee necessarily answers, without SDP or trunk credentials.

  ## Fields

  * `:session` - **required** - `:"Elixir.ExOpenAI.Components.session".t()`

  * `:transport` - **required** - `ExOpenAI.Components.LiveWebRTCTransport.t() | %{required(:type) => :sip}`
    WebRTC transport with an SDP answer, or SIP transport without SDP or trunk credentials. For SIP, attach a sideband using session.id to receive transport.ringing, transport.answered, and transport.failed notifications.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          session: :"Elixir.ExOpenAI.Components.session".t(),
          transport: ExOpenAI.Components.LiveWebRTCTransport.t() | %{required(:type) => :sip}
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:session) => :"Elixir.ExOpenAI.Components.session".input(),
              required(:transport) =>
                ExOpenAI.Components.LiveWebRTCTransport.input()
                | %{required(:type) => :sip | String.t()}
            }
  defstruct [:session, :transport]
end
