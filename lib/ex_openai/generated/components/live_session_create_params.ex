defmodule ExOpenAI.Components.LiveSessionCreateParams do
  use ExOpenAI.Jason

  @moduledoc """
  Initial configuration for a Live session, including its model, conversation instructions, audio, and delegated task handling.

  ## Fields

  * `:audio` - **optional** - `ExOpenAI.Components.LiveInitialSessionAudioParam.t()`
    Startup audio configuration. Only primary WebSockets accept audio.format; WebRTC and SIP negotiate their media format. Voice and format are immutable after startup.

  * `:client` - **optional** - `ExOpenAI.Components.LiveClientConfigParam.t()`
    Startup-only capabilities for an untrusted frontend attached to a unified WebRTC session. Trusted sideband connections are unaffected.

  * `:delegation` - **optional** - `ExOpenAI.Components.LiveClientDelegationParam.t() | ExOpenAI.Components.LiveResponsesDelegationParam.t() | nil`

  * `:input` - **optional** - `list(ExOpenAI.Components.LiveInitialItem.t())`
    Ordered text-only history supplied before startup. Supports developer, user, and assistant messages with one text part each; at most 128 messages and 8,192 rendered tokens in total.
    Constraints: maxItems: 128

  * `:instructions` - **optional** - `String.t() | nil`

  * `:model` - **required** - `ExOpenAI.Components.ModelIdsLive.t()`

  * `:store` - **optional** - `boolean()`
    Whether to store the session for later forking and recording download. Defaults to false for new sessions.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          audio: ExOpenAI.Components.LiveInitialSessionAudioParam.t() | nil,
          client: ExOpenAI.Components.LiveClientConfigParam.t() | nil,
          delegation:
            ((ExOpenAI.Components.LiveClientDelegationParam.t()
              | ExOpenAI.Components.LiveResponsesDelegationParam.t())
             | nil)
            | nil,
          input: list(ExOpenAI.Components.LiveInitialItem.t()) | nil,
          instructions: (String.t() | nil) | nil,
          model: ExOpenAI.Components.ModelIdsLive.t(),
          store: boolean() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:audio) => ExOpenAI.Components.LiveInitialSessionAudioParam.input(),
              optional(:client) => ExOpenAI.Components.LiveClientConfigParam.input(),
              optional(:delegation) =>
                (ExOpenAI.Components.LiveClientDelegationParam.input()
                 | ExOpenAI.Components.LiveResponsesDelegationParam.input())
                | nil,
              optional(:input) => list(ExOpenAI.Components.LiveInitialItem.input()),
              optional(:instructions) => String.t() | nil,
              required(:model) => ExOpenAI.Components.ModelIdsLive.input(),
              optional(:store) => boolean()
            }
  defstruct [:audio, :client, :delegation, :input, :instructions, :model, :store]
end
