defmodule ExOpenAI.Components.LiveSessionResourceParam do
  use ExOpenAI.Jason

  @moduledoc """
  The resolved Live session configuration and server-assigned session metadata.

  ## Fields

  * `:audio` - **optional** - `ExOpenAI.Components.LiveInitialSessionAudioParam.t()`
    Startup audio configuration. Only primary WebSockets accept audio.format; WebRTC and SIP negotiate their media format. Voice and format are immutable after startup.

  * `:client` - **optional** - `ExOpenAI.Components.LiveClientConfigParam.t()`
    Startup-only capabilities for an untrusted frontend attached to a unified WebRTC session. Trusted sideband connections are unaffected.

  * `:delegation` - **optional** - `ExOpenAI.Components.LiveClientDelegationParam.t() | ExOpenAI.Components.LiveResponsesDelegationParam.t() | nil`

  * `:expires_at` - **required** - `integer()`
    The Unix timestamp, in seconds, at which the Live session expires.

  * `:id` - **required** - `String.t()`
    The unique ID of the Live session. Use this ID for sideband connections, forking, and recording download.

  * `:input` - **optional** - `list(ExOpenAI.Components.LiveInitialItem.t())`
    Ordered text-only history supplied before startup. Supports developer, user, and assistant messages with one text part each; at most 128 messages and 8,192 rendered tokens in total.
    Constraints: maxItems: 128

  * `:instructions` - **optional** - `String.t() | nil`

  * `:model` - **required** - `ExOpenAI.Components.ModelIdsLive.t()`

  * `:status` - **required** - `:active`
    The status of the session snapshot. Always `active`, including the final snapshot in session.closed; use the event type to determine that the session has closed.
    Allowed values: `"active"`
    Default: `"active"`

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
          expires_at: integer(),
          id: String.t(),
          input: list(ExOpenAI.Components.LiveInitialItem.t()) | nil,
          instructions: (String.t() | nil) | nil,
          model: ExOpenAI.Components.ModelIdsLive.t(),
          status: :active,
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
              required(:expires_at) => integer(),
              required(:id) => String.t(),
              optional(:input) => list(ExOpenAI.Components.LiveInitialItem.input()),
              optional(:instructions) => String.t() | nil,
              required(:model) => ExOpenAI.Components.ModelIdsLive.input(),
              required(:status) => :active | String.t(),
              optional(:store) => boolean()
            }
  defstruct [
    :audio,
    :client,
    :delegation,
    :expires_at,
    :id,
    :input,
    :instructions,
    :model,
    :status,
    :store
  ]
end
