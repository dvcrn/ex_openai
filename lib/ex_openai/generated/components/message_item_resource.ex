defmodule ExOpenAI.Components.MessageItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A user or assistant message recorded in a session.

  ## Fields

  * `:content` - **required** - `list(ExOpenAI.Components.MessageContentResource.t())`
    The content of the message. User messages contain input text or images; assistant messages contain output text.
    Constraints: minItems: 0, maxItems: 2000

  * `:id` - **required** - `String.t() | nil`
    The ID of this item, or null for legacy user messages whose ID was not recorded.
    Constraints: minLength: 0

  * `:phase` - **required** - `ExOpenAI.Components.MessagePhaseResource.t() | nil`
    The phase of an assistant message. Null for user messages.

  * `:role` - **required** - `ExOpenAI.Components.SessionMessageRoleResource.t()`
    The role of the message author.

  * `:status` - **required** - `ExOpenAI.Components.OutputItemStatusResource.t()`
    The status of the message. User messages are always `completed`.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:message`
    The item type. Always `message`.
    Allowed values: `"message"`
    Default: `"message"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content: list(ExOpenAI.Components.MessageContentResource.t()),
          id: String.t() | nil,
          phase: ExOpenAI.Components.MessagePhaseResource.t() | nil,
          role: ExOpenAI.Components.SessionMessageRoleResource.t(),
          status: ExOpenAI.Components.OutputItemStatusResource.t(),
          turn_id: String.t(),
          type: :message
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) => list(ExOpenAI.Components.MessageContentResource.input()),
              required(:id) => String.t() | nil,
              required(:phase) => ExOpenAI.Components.MessagePhaseResource.input() | nil,
              required(:role) => ExOpenAI.Components.SessionMessageRoleResource.input(),
              required(:status) => ExOpenAI.Components.OutputItemStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :message | String.t()
            }
  defstruct [:content, :id, :phase, :role, :status, :turn_id, :type]
end
