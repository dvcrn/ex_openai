defmodule ExOpenAI.Components.ResponseOutputItemAddedEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a new output item is added.

  ## Fields

  * `:item` - **required** - `ExOpenAI.Components.OutputItem.t()`
    The output item that was added. For reasoning items, `encrypted_content`
  may be incomplete while the item is in progress. Use the reasoning item
  from the corresponding `response.output_item.done` event when passing it
  as input to a subsequent request.

  * `:output_index` - **required** - `integer()`
    The index of the output item that was added.

  * `:sequence_number` - **required** - `integer()`
    The sequence number of this event.

  * `:type` - **required** - `:"response.output_item.added"`
    The type of the event. Always `response.output_item.added`.
    Allowed values: `"response.output_item.added"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          item: ExOpenAI.Components.OutputItem.t(),
          output_index: integer(),
          sequence_number: integer(),
          type: :"response.output_item.added"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:item) => ExOpenAI.Components.OutputItem.input(),
              required(:output_index) => integer(),
              required(:sequence_number) => integer(),
              required(:type) => :"response.output_item.added" | String.t()
            }
  defstruct [:item, :output_index, :sequence_number, :type]
end
