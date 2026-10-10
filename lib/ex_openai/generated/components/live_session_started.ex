defmodule ExOpenAI.Components.LiveSessionStarted do
  use ExOpenAI.Jason

  @moduledoc """
  Returned when a Live session has started. Contains the resolved session configuration, including server defaults.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:session` - **required** - `ExOpenAI.Components.LiveSessionResourceParam.t()`

  * `:type` - **required** - `:"session.started"`
    The event type, always `session.started`.
    Allowed values: `"session.started"`
    Default: `"session.started"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          event_id: String.t(),
          session: ExOpenAI.Components.LiveSessionResourceParam.t(),
          type: :"session.started"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:event_id) => String.t(),
              required(:session) => ExOpenAI.Components.LiveSessionResourceParam.input(),
              required(:type) => :"session.started" | String.t()
            }
  defstruct [:client_event_id, :event_id, :session, :type]
end
