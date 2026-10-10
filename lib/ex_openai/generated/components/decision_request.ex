defmodule ExOpenAI.Components.DecisionRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema DecisionRequest.

  ## Fields

  * `:input` - **required** - `ExOpenAI.Components.DecisionInput.t()`

  * `:model` - **required** - `String.t()`
    Constraints: minLength: 0, maxLength: 1048576

  * `:questions` - **required** - `list(ExOpenAI.Components.QuestionParam.t())`
    Constraints: minItems: 1, maxItems: 200

  * `:safety_identifier` - **optional** - `String.t() | nil`
    Opaque caller-provided end-user identifier, scoped by the verified org. Match Responses' limit; this is never the authenticated user identity.
    Constraints: minLength: 0, maxLength: 128
  """
  @type t() :: %{
          __struct__: __MODULE__,
          input: ExOpenAI.Components.DecisionInput.t(),
          model: String.t(),
          questions: list(ExOpenAI.Components.QuestionParam.t()),
          safety_identifier: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:input) => ExOpenAI.Components.DecisionInput.input(),
              required(:model) => String.t(),
              required(:questions) => list(ExOpenAI.Components.QuestionParam.input()),
              optional(:safety_identifier) => String.t() | nil
            }
  defstruct [:input, :model, :questions, :safety_identifier]
end
