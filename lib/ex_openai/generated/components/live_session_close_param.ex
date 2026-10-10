defmodule ExOpenAI.Components.LiveSessionCloseParam do
  use ExOpenAI.Jason

  @moduledoc """
  Request that the Live session close. The terminal `session.closed` event contains the close reason and final usage.

  ## Fields

  * `:event_id` - **optional** - `String.t() | nil`

  * `:type` - **required** - `:"session.close"`
    The Live client event type. Always `session.close`.
    Allowed values: `"session.close"`
    Default: `"session.close"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: (String.t() | nil) | nil,
          type: :"session.close"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:event_id) => String.t() | nil,
              required(:type) => :"session.close" | String.t()
            }
  defstruct [:event_id, :type]
end
