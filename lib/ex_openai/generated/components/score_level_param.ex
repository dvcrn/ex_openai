defmodule ExOpenAI.Components.ScoreLevelParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ScoreLevelParam.

  ## Fields

  * `:description` - **optional** - `String.t()`
    Constraints: minLength: 0, maxLength: 1048576

  * `:label` - **required** - `String.t()`
    Constraints: minLength: 0, maxLength: 1048576
  """
  @type t() :: %{__struct__: __MODULE__, description: String.t() | nil, label: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{optional(:description) => String.t(), required(:label) => String.t()}
  defstruct [:description, :label]
end
