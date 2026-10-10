defmodule ExOpenAI.Components.LiveForkSessionConfigParam do
  use ExOpenAI.Jason

  @moduledoc """
  Overrides for a stored session after connecting to the fork WebSocket. An empty object inherits the stored configuration; do not supply a new model. audio.format applies only to the new WebSocket connection. client overrides are only supported for WebRTC forks.

  ## Fields

  * `:audio` - **optional** - `ExOpenAI.Components.LiveForkAudioParam.t()`
    Audio format for a WebSocket fork. WebRTC forks negotiate their audio format and must omit this field.

  * `:client` - **optional** - `ExOpenAI.Components.LiveClientConfigParam.t()`
    Frontend data-channel permissions for a WebRTC fork. Omitted permissions inherit the stored values. Not supported for WebSocket forks.

  * `:delegation` - **optional** - `ExOpenAI.Components.LiveResponsesDelegationUpdateParam.t()`
    Overrides for the stored session’s Responses backend. Only supported when the stored session already uses Responses delegation; the delegation type cannot change.

  * `:store` - **optional** - `boolean()`
    Whether to store the forked session. Omission inherits the stored session's setting.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          audio: ExOpenAI.Components.LiveForkAudioParam.t() | nil,
          client: ExOpenAI.Components.LiveClientConfigParam.t() | nil,
          delegation: ExOpenAI.Components.LiveResponsesDelegationUpdateParam.t() | nil,
          store: boolean() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:audio) => ExOpenAI.Components.LiveForkAudioParam.input(),
              optional(:client) => ExOpenAI.Components.LiveClientConfigParam.input(),
              optional(:delegation) =>
                ExOpenAI.Components.LiveResponsesDelegationUpdateParam.input(),
              optional(:store) => boolean()
            }
  defstruct [:audio, :client, :delegation, :store]
end
