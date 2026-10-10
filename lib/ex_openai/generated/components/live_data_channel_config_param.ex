defmodule ExOpenAI.Components.LiveDataChannelConfigParam do
  use ExOpenAI.Jason

  @moduledoc """
  Control which Live events an untrusted WebRTC frontend can send and receive over its data channel. These restrictions do not apply to trusted sideband connections.

  ## Fields

  * `:allowed_client_events` - **optional** - `:all | list(String.t())`
    Client event types that the frontend data channel may send. Use 'all' to allow every client event; an empty array allows none. Omission preserves the existing allow-all behavior.

  * `:allowed_server_events` - **optional** - `:all | list(ExOpenAI.Components.LiveAllowedServerEventParam.t())`
    Server events that may be sent to the frontend data channel. Use 'all' to allow every server event; an empty array allows none. Omission preserves the existing allow-all behavior. Responses events use an object with type 'response.event' and a response_event selector.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          allowed_client_events: (:all | list(String.t())) | nil,
          allowed_server_events:
            (:all | list(ExOpenAI.Components.LiveAllowedServerEventParam.t())) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:allowed_client_events) => (:all | String.t()) | list(String.t()),
              optional(:allowed_server_events) =>
                (:all | String.t())
                | list(ExOpenAI.Components.LiveAllowedServerEventParam.input())
            }
  defstruct [:allowed_client_events, :allowed_server_events]
end
