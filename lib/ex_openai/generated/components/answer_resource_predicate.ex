defmodule ExOpenAI.Components.AnswerResourcePredicate do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema AnswerResourcePredicate.

  ## Fields

  * `:name` - **required** - `String.t() | nil`
    Constraints: minLength: 0

  * `:probability` - **required** - `number()`

  * `:type` - **required** - `:predicate`
    The type of the object. Always `predicate`.
    Allowed values: `"predicate"`
    Default: `"predicate"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          name: String.t() | nil,
          probability: number(),
          type: :predicate
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:name) => String.t() | nil,
              required(:probability) => number(),
              required(:type) => :predicate | String.t()
            }
  defstruct [:name, :probability, :type]
end
