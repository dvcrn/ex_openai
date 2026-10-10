defmodule ExOpenAI.Components.QuestionParamPredicate do
  use ExOpenAI.Jason

  @moduledoc """
  Estimate how likely it is that a statement about the input is true.

  ## Fields

  * `:instructions` - **required** - `String.t()`
    Constraints: minLength: 0, maxLength: 1048576

  * `:name` - **optional** - `String.t()`
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:predicate`
    The type of the object. Always `predicate`.
    Allowed values: `"predicate"`
    Default: `"predicate"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          instructions: String.t(),
          name: String.t() | nil,
          type: :predicate
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:instructions) => String.t(),
              optional(:name) => String.t(),
              required(:type) => :predicate | String.t()
            }
  defstruct [:instructions, :name, :type]
end
