defmodule ExOpenAI.Components.LiveSessionStartEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Start a Live session on a primary WebSocket. Send this event before other commands and wait for `session.started`.

  ## Fields

  * `:event_id` - **optional** - `String.t() | nil`

  * `:session` - **required** - `ExOpenAI.Components.LiveSessionCreateParams.t()`
    Initial configuration for a primary WebSocket. Send session.start first and wait for session.started before application commands. WebRTC creation already starts the session; do not send this event again on its data channel.

  * `:type` - **required** - `:"session.start"`
    The Live client event type. Always `session.start`.
    Allowed values: `"session.start"`
    Default: `"session.start"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: (String.t() | nil) | nil,
          session: ExOpenAI.Components.LiveSessionCreateParams.t(),
          type: :"session.start"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:event_id) => String.t() | nil,
              required(:session) => ExOpenAI.Components.LiveSessionCreateParams.input(),
              required(:type) => :"session.start" | String.t()
            }
  defstruct [:event_id, :session, :type]
end
