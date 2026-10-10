defmodule ExOpenAI.Components.LiveInitialAssistantMessageItemParam do
  use ExOpenAI.Jason

  @moduledoc """
  An assistant message included in the initial text history of a Live session.

  ## Fields

  * `:content` - **required** - `list( ExOpenAI.Components.LiveInitialTextContentPartParam.t() | ExOpenAI.Components.LiveInitialOutputTextContentPartParam.t() )`
    The message content. Supply exactly one text part for the initial Live conversation history.
    Constraints: minItems: 1, maxItems: 1

  * `:id` - **optional** - `String.t() | nil`

  * `:role` - **required** - `:assistant`
    The author of this history message. Always `assistant`.
    Allowed values: `"assistant"`
    Default: `"assistant"`

  * `:status` - **optional** - `ExOpenAI.Components.LiveInitialMessageStatus.t() | nil`

  * `:type` - **optional** - `:message`
    The history item type. Always `message`.
    Allowed values: `"message"`
    Default: `"message"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content:
            list(
              ExOpenAI.Components.LiveInitialTextContentPartParam.t()
              | ExOpenAI.Components.LiveInitialOutputTextContentPartParam.t()
            ),
          id: (String.t() | nil) | nil,
          role: :assistant,
          status: (ExOpenAI.Components.LiveInitialMessageStatus.t() | nil) | nil,
          type: :message | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) =>
                list(
                  ExOpenAI.Components.LiveInitialTextContentPartParam.input()
                  | ExOpenAI.Components.LiveInitialOutputTextContentPartParam.input()
                ),
              optional(:id) => String.t() | nil,
              required(:role) => :assistant | String.t(),
              optional(:status) => ExOpenAI.Components.LiveInitialMessageStatus.input() | nil,
              optional(:type) => :message | String.t()
            }
  defstruct [:content, :id, :role, :status, :type]
end
