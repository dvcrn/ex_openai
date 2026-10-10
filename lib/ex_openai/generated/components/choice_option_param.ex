defmodule ExOpenAI.Components.ChoiceOptionParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ChoiceOptionParam.

  ## Fields

  * `:description` - **optional** - `String.t()`
    Constraints: minLength: 0, maxLength: 1048576

  * `:value` - **required** - `ExOpenAI.Components.ChoiceValueParam.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          description: String.t() | nil,
          value: ExOpenAI.Components.ChoiceValueParam.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:description) => String.t(),
              required(:value) => ExOpenAI.Components.ChoiceValueParam.input()
            }
  defstruct [:description, :value]
end
