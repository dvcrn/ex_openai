defmodule ExOpenAI.Components.LiveTransportAnswered do
  use ExOpenAI.Jason

  @moduledoc """
  The outbound SIP provider leg answered and media is established. Delivered only to sideband observers.

  ## Fields

  * `:event_id` - **required** - `String.t()`

  * `:session_id` - **required** - `String.t()`
    The canonical Live session ID.

  * `:type` - **required** - `:"transport.answered"`
    Allowed values: `"transport.answered"`
    Default: `"transport.answered"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t(),
          session_id: String.t(),
          type: :"transport.answered"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_id) => String.t(),
              required(:session_id) => String.t(),
              required(:type) => :"transport.answered" | String.t()
            }
  defstruct [:event_id, :session_id, :type]
end
