defmodule ExOpenAI.Components.AnswerResourceScore do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema AnswerResourceScore.

  ## Fields

  * `:confidence` - **required** - `number()`

  * `:name` - **required** - `String.t() | nil`
    Constraints: minLength: 0

  * `:probabilities` - **required** - `list(ExOpenAI.Components.ScoreProbabilityResource.t())`
    Constraints: minItems: 0, maxItems: 2000

  * `:score` - **required** - `number()`

  * `:type` - **required** - `:score`
    The type of the object. Always `score`.
    Allowed values: `"score"`
    Default: `"score"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          confidence: number(),
          name: String.t() | nil,
          probabilities: list(ExOpenAI.Components.ScoreProbabilityResource.t()),
          score: number(),
          type: :score
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:confidence) => number(),
              required(:name) => String.t() | nil,
              required(:probabilities) =>
                list(ExOpenAI.Components.ScoreProbabilityResource.input()),
              required(:score) => number(),
              required(:type) => :score | String.t()
            }
  defstruct [:confidence, :name, :probabilities, :score, :type]
end
