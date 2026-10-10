defmodule ExOpenAI.Components.LiveResponseCreateParam do
  use ExOpenAI.Jason

  @moduledoc """
  Request a response from the Live session’s Responses backend, or continue a delegated response waiting for tool results. Requires Responses delegation.

  ## Fields

  * `:event_id` - **optional** - `String.t() | nil`

  * `:type` - **required** - `:"response.create"`
    The Live client event type. Always `response.create`.
    Allowed values: `"response.create"`
    Default: `"response.create"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: (String.t() | nil) | nil,
          type: :"response.create"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:event_id) => String.t() | nil,
              required(:type) => :"response.create" | String.t()
            }
  defstruct [:event_id, :type]
end
