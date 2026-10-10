defmodule ExOpenAI.Components.OutputTextResource do
  use ExOpenAI.Jason

  @moduledoc """
  A text content part produced by the agent.

  ## Fields

  * `:text` - **required** - `String.t()`
    The text produced by the agent.
    Constraints: minLength: 0

  * `:type` - **required** - `:output_text`
    The content type. Always `output_text`.
    Allowed values: `"output_text"`
    Default: `"output_text"`
  """
  @type t() :: %{__struct__: __MODULE__, text: String.t(), type: :output_text}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:text) => String.t(), required(:type) => :output_text | String.t()}
  defstruct [:text, :type]
end
