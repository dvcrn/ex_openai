defmodule ExOpenAI.Components.LiveTransportRinging do
  use ExOpenAI.Jason

  @moduledoc """
  The outbound SIP provider leg is ringing or providing early media. Delivered only to sideband observers.

  ## Fields

  * `:event_id` - **required** - `String.t()`

  * `:session_id` - **required** - `String.t()`
    The canonical Live session ID.

  * `:type` - **required** - `:"transport.ringing"`
    Allowed values: `"transport.ringing"`
    Default: `"transport.ringing"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          session_id: String.t(),
          type: :"transport.ringing"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:session_id) => String.t(),
              required(:type) => :"transport.ringing" | String.t()
            }
  defstruct [:event_id, :session_id, :type]
end
