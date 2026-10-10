defmodule ExOpenAI.Components.AssistantMessageItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  An assistant message produced by the agent.

  ## Fields

  * `:content` - **required** - `list(ExOpenAI.Components.OutputTextResource.t())`
    The content of the message.
    Constraints: minItems: 0, maxItems: 2000

  * `:id` - **required** - `String.t()`
    The ID of the message.
    Constraints: minLength: 0

  * `:phase` - **required** - `ExOpenAI.Components.MessagePhaseResource.t() | nil`
    The phase of the assistant message.

  * `:role` - **required** - `:assistant`
    The role of the message author. Always `assistant`.
    Allowed values: `"assistant"`
    Default: `"assistant"`

  * `:status` - **required** - `ExOpenAI.Components.OutputItemStatusResource.t()`
    The status of the message.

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
          content: list(ExOpenAI.Components.OutputTextResource.t()),
          id: String.t(),
          phase: ExOpenAI.Components.MessagePhaseResource.t() | nil,
          role: :assistant,
          status: ExOpenAI.Components.OutputItemStatusResource.t(),
          turn_id: String.t(),
          type: :message
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) => list(ExOpenAI.Components.OutputTextResource.input()),
              required(:id) => String.t(),
              required(:phase) => ExOpenAI.Components.MessagePhaseResource.input() | nil,
              required(:role) => :assistant | String.t(),
              required(:status) => ExOpenAI.Components.OutputItemStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :message | String.t()
            }
  defstruct [:content, :id, :phase, :role, :status, :turn_id, :type]
end
