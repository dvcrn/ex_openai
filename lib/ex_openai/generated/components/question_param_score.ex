defmodule ExOpenAI.Components.QuestionParamScore do
  use ExOpenAI.Jason

  @moduledoc """
  Rate the input against the supplied ordered levels.

  ## Fields

  * `:instructions` - **required** - `String.t()`
    Constraints: minLength: 0, maxLength: 1048576

  * `:levels` - **required** - `list(ExOpenAI.Components.ScoreLevelParam.t())`
    Constraints: minItems: 2, maxItems: 10

  * `:name` - **optional** - `String.t()`
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:score`
    The type of the object. Always `score`.
    Allowed values: `"score"`
    Default: `"score"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          instructions: String.t(),
          levels: list(ExOpenAI.Components.ScoreLevelParam.t()),
          name: String.t() | nil,
          type: :score
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:instructions) => String.t(),
              required(:levels) => list(ExOpenAI.Components.ScoreLevelParam.input()),
              optional(:name) => String.t(),
              required(:type) => :score | String.t()
            }
  defstruct [:instructions, :levels, :name, :type]
end
