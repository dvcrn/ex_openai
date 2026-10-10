defmodule ExOpenAI.Components.LiveSessionUpdated do
  use ExOpenAI.Jason

  @moduledoc """
  Returned when a Live session update is accepted. Contains the resolved session configuration after the update.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:session` - **required** - `ExOpenAI.Components.LiveSessionResourceParam.t()`

  * `:type` - **required** - `:"session.updated"`
    The event type, always `session.updated`.
    Allowed values: `"session.updated"`
    Default: `"session.updated"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          event_id: String.t(),
          session: ExOpenAI.Components.LiveSessionResourceParam.t(),
          type: :"session.updated"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:event_id) => String.t(),
              required(:session) => ExOpenAI.Components.LiveSessionResourceParam.input(),
              required(:type) => :"session.updated" | String.t()
            }
  defstruct [:client_event_id, :event_id, :session, :type]
end
