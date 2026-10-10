defmodule ExOpenAI.Components.DecisionInputMessage do
  use ExOpenAI.Jason

  @moduledoc """
  A user message containing text or images.

  ## Fields

  * `:content` - **required** - `ExOpenAI.Components.DecisionInputContent.t()`

  * `:role` - **required** - `:user`
    Allowed values: `"user"`
    Default: `"user"`

  * `:type` - **optional** - `:message`
    Allowed values: `"message"`
    Default: `"message"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content: ExOpenAI.Components.DecisionInputContent.t(),
          role: :user,
          type: :message | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) => ExOpenAI.Components.DecisionInputContent.input(),
              required(:role) => :user | String.t(),
              optional(:type) => :message | String.t()
            }
  defstruct [:content, :role, :type]
end
