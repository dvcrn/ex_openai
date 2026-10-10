defmodule ExOpenAI.Components.MessageContentResourceOutputText do
  use ExOpenAI.Jason

  @moduledoc """
  Text produced by the assistant.

  ## Fields

  * `:text` - **required** - `String.t()`
    The text produced by the assistant.
    Constraints: minLength: 0

  * `:type` - **required** - `:output_text`
    The type of the object. Always `output_text`.
    Allowed values: `"output_text"`
    Default: `"output_text"`
  """
  @type t() :: %{__struct__: __MODULE__, text: String.t(), type: :output_text}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:text) => String.t(), required(:type) => :output_text | String.t()}
  defstruct [:text, :type]
end
