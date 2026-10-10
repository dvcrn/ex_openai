defmodule ExOpenAI.Components.TextFormatResourceText do
  use ExOpenAI.Jason

  @moduledoc """
  Generates ordinary text without a structured-output constraint.

  ## Fields

  * `:type` - **required** - `:text`
    The type of the object. Always `text`.
    Allowed values: `"text"`
    Default: `"text"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :text}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :text | String.t()}
  defstruct [:type]
end
