defmodule ExOpenAI.Components.SessionItemListResource do
  use ExOpenAI.Jason

  @moduledoc """
  A page of messages, reasoning, and tool calls from a session's item history.

  ## Fields

  * `:data` - **required** - `list(ExOpenAI.Components.SessionTurnItemResource.t())`
    The resources returned in this page, in the requested sort order.
    Constraints: minItems: 0, maxItems: 2000

  * `:first_id` - **required** - `String.t() | nil`
    The ID of the first resource in `data`, or `null` if the page is empty.
    Constraints: minLength: 0

  * `:has_more` - **required** - `boolean()`
    Whether there are more resources to retrieve after this page.

  * `:last_id` - **required** - `String.t() | nil`
    The ID of the last resource in `data`, or `null` if the page is empty. Pass this as `after` with the same order and filters.
    Constraints: minLength: 0

  * `:object` - **required** - `:list`
    The object type, which is always `list`.
    Allowed values: `"list"`
    Default: `"list"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          data: list(ExOpenAI.Components.SessionTurnItemResource.t()),
          first_id: String.t() | nil,
          has_more: boolean(),
          last_id: String.t() | nil,
          object: :list
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:data) => list(ExOpenAI.Components.SessionTurnItemResource.input()),
              required(:first_id) => String.t() | nil,
              required(:has_more) => boolean(),
              required(:last_id) => String.t() | nil,
              required(:object) => :list | String.t()
            }
  defstruct [:data, :first_id, :has_more, :last_id, :object]
end
