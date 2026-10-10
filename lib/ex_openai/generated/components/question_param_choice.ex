defmodule ExOpenAI.Components.QuestionParamChoice do
  use ExOpenAI.Jason

  @moduledoc """
  Choose from the supplied options based on the input.

  ## Fields

  * `:choices` - **required** - `list(ExOpenAI.Components.ChoiceOptionParam.t())`
    Provide between 2 and 255 choices. Each choice must be unique.
    Constraints: minItems: 2, maxItems: 255

  * `:instructions` - **required** - `String.t()`
    Constraints: minLength: 0, maxLength: 1048576

  * `:name` - **optional** - `String.t()`
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:choice`
    The type of the object. Always `choice`.
    Allowed values: `"choice"`
    Default: `"choice"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          choices: list(ExOpenAI.Components.ChoiceOptionParam.t()),
          instructions: String.t(),
          name: String.t() | nil,
          type: :choice
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:choices) => list(ExOpenAI.Components.ChoiceOptionParam.input()),
              required(:instructions) => String.t(),
              optional(:name) => String.t(),
              required(:type) => :choice | String.t()
            }
  defstruct [:choices, :instructions, :name, :type]
end
