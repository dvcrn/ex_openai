defmodule ExOpenAI.Components.LiveInitialOutputTextContentPartParam do
  use ExOpenAI.Jason

  @moduledoc """
  Assistant output text supplied as conversation history when starting a Live session.

  ## Fields

  * `:text` - **required** - `String.t()`
    The message text to include in the Live session’s initial conversation history.

  * `:type` - **required** - `:output_text`
    The text content type. Always `output_text`.
    Allowed values: `"output_text"`
    Default: `"output_text"`
  """
  @type t() :: %{__struct__: __MODULE__, text: String.t(), type: :output_text}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:text) => String.t(), required(:type) => :output_text | String.t()}
  defstruct [:text, :type]
end
