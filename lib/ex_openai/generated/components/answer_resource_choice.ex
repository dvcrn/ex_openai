defmodule ExOpenAI.Components.AnswerResourceChoice do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema AnswerResourceChoice.

  ## Fields

  * `:choice` - **required** - `ExOpenAI.Components.ChoiceValueResource.t()`

  * `:confidence` - **required** - `number()`

  * `:name` - **required** - `String.t() | nil`
    Constraints: minLength: 0

  * `:probabilities` - **required** - `list(ExOpenAI.Components.ChoiceProbabilityResource.t())`
    Constraints: minItems: 0, maxItems: 2000

  * `:type` - **required** - `:choice`
    The type of the object. Always `choice`.
    Allowed values: `"choice"`
    Default: `"choice"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          choice: ExOpenAI.Components.ChoiceValueResource.t(),
          confidence: number(),
          name: String.t() | nil,
          probabilities: list(ExOpenAI.Components.ChoiceProbabilityResource.t()),
          type: :choice
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:choice) => ExOpenAI.Components.ChoiceValueResource.input(),
              required(:confidence) => number(),
              required(:name) => String.t() | nil,
              required(:probabilities) =>
                list(ExOpenAI.Components.ChoiceProbabilityResource.input()),
              required(:type) => :choice | String.t()
            }
  defstruct [:choice, :confidence, :name, :probabilities, :type]
end
