defmodule ExOpenAI.Components.LiveInfoEvent do
  use ExOpenAI.Jason

  @moduledoc """
  An informational notice about the Live session, such as the event permissions applied to a frontend data channel.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:code` - **required** - `String.t()`
    A machine-readable code for the notice, such as `data_channel_permissions`.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:message` - **required** - `String.t()`
    A human-readable explanation of the Live session notice.

  * `:type` - **required** - `:info`
    The event type, always `info`.
    Allowed values: `"info"`
    Default: `"info"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          code: String.t(),
          event_id: String.t(),
          message: String.t(),
          type: :info
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:code) => String.t(),
              required(:event_id) => String.t(),
              required(:message) => String.t(),
              required(:type) => :info | String.t()
            }
  defstruct [:client_event_id, :code, :event_id, :message, :type]
end
