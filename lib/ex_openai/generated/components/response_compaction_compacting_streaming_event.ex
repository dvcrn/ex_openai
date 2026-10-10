defmodule ExOpenAI.Components.ResponseCompactionCompactingStreamingEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when new summary content is sampled for a compaction trigger. Contains no summary content.

  ## Fields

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
          item_id: String.t(),
          output_index: integer(),
          sequence_number: integer(),
          type: :"response.compaction.compacting"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:item_id) => String.t(),
              required(:output_index) => integer(),
              required(:sequence_number) => integer(),
              required(:type) => :"response.compaction.compacting" | String.t()
            }
  defstruct [:item_id, :output_index, :sequence_number, :type]
end
