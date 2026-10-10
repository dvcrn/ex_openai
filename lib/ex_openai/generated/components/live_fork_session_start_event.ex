defmodule ExOpenAI.Components.LiveForkSessionStartEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Start a Live session after connecting to a stored session’s fork WebSocket. Send an empty `session` object to use the stored configuration.

  ## Fields

  * `:event_id` - **optional** - `String.t() | nil`

  * `:session` - **required** - `ExOpenAI.Components.LiveForkSessionConfigParam.t()`
    Overrides for a stored session after connecting to the fork WebSocket. An empty object inherits the stored configuration; do not supply a new model. audio.format applies only to the new WebSocket connection. client overrides are only supported for WebRTC forks.

  * `:type` - **required** - `:"session.start"`
    The Live client event type. Always `session.start`.
    Allowed values: `"session.start"`
    Default: `"session.start"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: (String.t() | nil) | nil,
          session: ExOpenAI.Components.LiveForkSessionConfigParam.t(),
          type: :"session.start"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:event_id) => String.t() | nil,
              required(:session) => ExOpenAI.Components.LiveForkSessionConfigParam.input(),
              required(:type) => :"session.start" | String.t()
            }
  defstruct [:event_id, :session, :type]
end
