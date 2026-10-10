defmodule ExOpenAI.Components.BetaResponseCompactionCompactingStreamingEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when new summary content is sampled for a compaction trigger. Contains no summary content.

  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.BetaAgentTag.t()`
    The agent that owns this multi-agent streaming event.

  * `:item_id` - **required** - `String.t()`
    The ID of the compaction output item.

  * `:output_index` - **required** - `integer()`
    The index of the compaction output item.

  * `:sequence_number` - **required** - `integer()`
    The sequence number of the event that was emitted.

  * `:type` - **required** - `:"response.compaction.compacting"`
    The type of the event, always `response.compaction.compacting`.
    Allowed values: `"response.compaction.compacting"`
    Default: `"response.compaction.compacting"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: ExOpenAI.Components.BetaAgentTag.t() | nil,
          item_id: String.t(),
          output_index: integer(),
          sequence_number: integer(),
          type: :"response.compaction.compacting"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.BetaAgentTag.input(),
              required(:item_id) => String.t(),
              required(:output_index) => integer(),
              required(:sequence_number) => integer(),
              required(:type) => :"response.compaction.compacting" | String.t()
            }
  defstruct [:agent, :item_id, :output_index, :sequence_number, :type]
end
