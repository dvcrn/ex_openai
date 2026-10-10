defmodule ExOpenAI.Components.LiveTransportFailed do
  use ExOpenAI.Jason

  @moduledoc """
  An asynchronous outbound SIP setup failure. Delivered only to sideband observers.

  ## Fields

  * `:error` - **required** - `ExOpenAI.Components.LiveTransportCallError.t()`

  * `:event_id` - **required** - `String.t()`

  * `:session_id` - **required** - `String.t()`
    The canonical Live session ID.

  * `:type` - **required** - `:"transport.failed"`
    Allowed values: `"transport.failed"`
    Default: `"transport.failed"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          error: ExOpenAI.Components.LiveTransportCallError.t(),
          event_id: String.t(),
          session_id: String.t(),
          type: :"transport.failed"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:error) => ExOpenAI.Components.LiveTransportCallError.input(),
              required(:event_id) => String.t(),
              required(:session_id) => String.t(),
              required(:type) => :"transport.failed" | String.t()
            }
  defstruct [:error, :event_id, :session_id, :type]
end
