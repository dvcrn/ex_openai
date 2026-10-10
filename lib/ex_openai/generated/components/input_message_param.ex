defmodule ExOpenAI.Components.InputMessageParam do
  use ExOpenAI.Jason

  @moduledoc """
  A user message submitted to a session.

  ## Fields

  * `:content` - **required** - `list(ExOpenAI.Components.InputContentParam.t())`
    The content of the message.
    Constraints: minItems: 0, maxItems: 16384

  * `:role` - **required** - `:user`
    The role of the message author. Always `user`.
    Allowed values: `"user"`
    Default: `"user"`

  * `:type` - **optional** - `:message`
    The type of the input item. Always `message`.
    Allowed values: `"message"`
    Default: `"message"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content: list(ExOpenAI.Components.InputContentParam.t()),
          role: :user,
          type: :message | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) => list(ExOpenAI.Components.InputContentParam.input()),
              required(:role) => :user | String.t(),
              optional(:type) => :message | String.t()
            }
  defstruct [:content, :role, :type]
end
