defmodule ExOpenAI.Components.RealtimeClientEventConversationItemCreate do
  use ExOpenAI.Jason

  @moduledoc """
  Add a new Item to the Conversation's context, including messages, function
  calls, and function call responses. This event can be used both to populate a
  "history" of the conversation and to add new items mid-stream, but has the
  current limitation that it cannot populate assistant audio messages.

  If successful, the server will emit a `conversation.item.added` event and,
  when the item is finalized, a `conversation.item.done` event. Otherwise, an
  `error` event will be sent.


  ## Fields

  * `:event_id` - **optional** - `String.t()`
    Optional client-generated ID used to identify this event.
    Constraints: maxLength: 512

  * `:item` - **required** - `ExOpenAI.Components.RealtimeConversationItem.t()`

  * `:previous_item_id` - **optional** - `String.t()`
    The ID of the preceding item after which the new item will be inserted. If not set, the new item will be appended to the end of the conversation.

  If set to `root`, the new item will be added to the beginning of the conversation.

  If set to an existing ID, it allows an item to be inserted mid-conversation. If the ID cannot be found, an error will be returned and the item will not be added.

  * `:type` - **required** - `:"conversation.item.create"`
    The event type, must be `conversation.item.create`.
    Allowed values: `"conversation.item.create"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: String.t() | nil,
          item: ExOpenAI.Components.RealtimeConversationItem.t(),
          previous_item_id: String.t() | nil,
          type: :"conversation.item.create"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:event_id) => String.t(),
              required(:item) => ExOpenAI.Components.RealtimeConversationItem.input(),
              optional(:previous_item_id) => String.t(),
              required(:type) => :"conversation.item.create" | String.t()
            }
  defstruct [:event_id, :item, :previous_item_id, :type]
end
