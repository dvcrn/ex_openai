defmodule ExOpenAI.Components.AnswerResourceRefusal do
  use ExOpenAI.Jason

  @moduledoc """
  The model declined to answer this question. Other questions in the same request can still receive answers.

  ## Fields

  * `:name` - **required** - `String.t() | nil`
    Constraints: minLength: 0

  * `:type` - **required** - `:refusal`
    The type of the object. Always `refusal`.
    Allowed values: `"refusal"`
    Default: `"refusal"`
  """
  @type t() :: %{__struct__: __MODULE__, name: String.t() | nil, type: :refusal}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:name) => String.t() | nil, required(:type) => :refusal | String.t()}
  defstruct [:name, :type]
end
