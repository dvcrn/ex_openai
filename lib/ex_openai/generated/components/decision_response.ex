defmodule ExOpenAI.Components.DecisionResponse do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema DecisionResponse.

  ## Fields

  * `:answers` - **required** - `list(ExOpenAI.Components.AnswerResource.t())`
    Constraints: minItems: 0, maxItems: 2000

  * `:model` - **required** - `String.t()`
    Constraints: minLength: 0

  * `:usage` - **required** - `ExOpenAI.Components.ResponseUsageResource.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          answers: list(ExOpenAI.Components.AnswerResource.t()),
          model: String.t(),
          usage: ExOpenAI.Components.ResponseUsageResource.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:answers) => list(ExOpenAI.Components.AnswerResource.input()),
              required(:model) => String.t(),
              required(:usage) => ExOpenAI.Components.ResponseUsageResource.input()
            }
  defstruct [:answers, :model, :usage]
end
