defmodule ExOpenAI.Components.LiveInitialInputTextContentPartParam do
  use ExOpenAI.Jason

  @moduledoc """
  Text supplied in a developer or user message when starting a Live session.

  ## Fields

  * `:text` - **required** - `String.t()`
    The message text to include in the Live session’s initial conversation history.

  * `:type` - **optional** - `:input_text`
    The text content type. Always `input_text`.
    Allowed values: `"input_text"`
    Default: `"input_text"`
  """
  @type t() :: %{__struct__: __MODULE__, text: String.t(), type: :input_text | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:text) => String.t(), optional(:type) => :input_text | String.t()}
  defstruct [:text, :type]
end
