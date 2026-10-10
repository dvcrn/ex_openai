defmodule ExOpenAI.Components.LiveTransportDTMFSend do
  use ExOpenAI.Jason

  @moduledoc """
  A SIP DTMF keypress successfully sent to the SIP trunk. Delivered only to sideband observers; this is not a client command.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command, when supplied.

  * `:event` - **required** - `String.t()`
    Constraints: minLength: 1, maxLength: 1, pattern: "^[0-9A-D*#]$"

  * `:event_id` - **required** - `String.t()`

  * `:type` - **required** - `:"transport.dtmf.send"`
    Allowed values: `"transport.dtmf.send"`
    Default: `"transport.dtmf.send"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          event: String.t(),
          event_id: String.t(),
          type: :"transport.dtmf.send"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:event) => String.t(),
              required(:event_id) => String.t(),
              required(:type) => :"transport.dtmf.send" | String.t()
            }
  defstruct [:client_event_id, :event, :event_id, :type]
end
