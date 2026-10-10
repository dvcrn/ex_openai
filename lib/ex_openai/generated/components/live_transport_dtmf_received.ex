defmodule ExOpenAI.Components.LiveTransportDTMFReceived do
  use ExOpenAI.Jason

  @moduledoc """
  A SIP DTMF keypress received from the caller. Delivered only to sideband observers.

  ## Fields

  * `:event` - **required** - `String.t()`
    Constraints: minLength: 1, maxLength: 1, pattern: "^[0-9A-D*#]$"

  * `:event_id` - **required** - `String.t()`

  * `:type` - **required** - `:"transport.dtmf.received"`
    Allowed values: `"transport.dtmf.received"`
    Default: `"transport.dtmf.received"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event: String.t(),
          event_id: String.t(),
          type: :"transport.dtmf.received"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event) => String.t(),
              required(:event_id) => String.t(),
              required(:type) => :"transport.dtmf.received" | String.t()
            }
  defstruct [:event, :event_id, :type]
end
