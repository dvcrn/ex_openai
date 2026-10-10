defmodule ExOpenAI.Components.ReasoningItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A reasoning item produced by the agent.

  ## Fields

  * `:id` - **required** - `String.t()`
    The ID of the reasoning item.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.OutputItemStatusResource.t() | nil`
    The status of the reasoning item.

  * `:summary` - **required** - `list(ExOpenAI.Components.SummaryTextResource.t())`
    The reasoning summaries produced by the agent.
    Constraints: minItems: 0, maxItems: 2000

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:reasoning`
    The item type. Always `reasoning`.
    Allowed values: `"reasoning"`
    Default: `"reasoning"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          id: String.t(),
          status: ExOpenAI.Components.OutputItemStatusResource.t() | nil,
          summary: list(ExOpenAI.Components.SummaryTextResource.t()),
          turn_id: String.t(),
          type: :reasoning
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:id) => String.t(),
              required(:status) => ExOpenAI.Components.OutputItemStatusResource.input() | nil,
              required(:summary) => list(ExOpenAI.Components.SummaryTextResource.input()),
              required(:turn_id) => String.t(),
              required(:type) => :reasoning | String.t()
            }
  defstruct [:id, :status, :summary, :turn_id, :type]
end
