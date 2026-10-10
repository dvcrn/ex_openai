defmodule ExOpenAI.Components.LiveClientConfigParam do
  use ExOpenAI.Jason

  @moduledoc """
  Startup-only capabilities for an untrusted frontend attached to a unified WebRTC session. Trusted sideband connections are unaffected.

  ## Fields

  * `:data_channel` - **required** - `ExOpenAI.Components.LiveDataChannelConfigParam.t()`
    Client and server event permissions for the WebRTC frontend data channel.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          data_channel: ExOpenAI.Components.LiveDataChannelConfigParam.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{required(:data_channel) => ExOpenAI.Components.LiveDataChannelConfigParam.input()}
  defstruct [:data_channel]
end
