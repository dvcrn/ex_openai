defmodule ExOpenAI.Components.DecisionInputText do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema DecisionInputText.

  ## Fields

  * `:text` - **required** - `String.t()`
    Constraints: minLength: 0, maxLength: 10485760

  * `:type` - **required** - `:input_text`
    Allowed values: `"input_text"`
    Default: `"input_text"`
  """
  @type t() :: %{__struct__: __MODULE__, text: String.t(), type: :input_text}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:text) => String.t(), required(:type) => :input_text | String.t()}
  defstruct [:text, :type]
end
