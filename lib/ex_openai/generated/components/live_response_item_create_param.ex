defmodule ExOpenAI.Components.LiveResponseItemCreateParam do
  use ExOpenAI.Jason

  @moduledoc """
  Add an input item to the Live session’s Responses backend. Requires Responses delegation; use `response.create` to request a response.

  ## Fields

  * `:event_id` - **optional** - `String.t() | nil`

  * `:item` - **required** - `ExOpenAI.Components.InputItem.t()`
    An input item to append to the Responses backend conversation, such as a user message or a function tool result.

  * `:type` - **required** - `:"response.item.create"`
    The Live client event type. Always `response.item.create`.
    Allowed values: `"response.item.create"`
    Default: `"response.item.create"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: (String.t() | nil) | nil,
          item: ExOpenAI.Components.InputItem.t(),
          type: :"response.item.create"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:event_id) => String.t() | nil,
              required(:item) => ExOpenAI.Components.InputItem.input(),
              required(:type) => :"response.item.create" | String.t()
            }
  defstruct [:event_id, :item, :type]
end
