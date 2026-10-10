defmodule ExOpenAI.Components.WebSearchActionResourceOther do
  use ExOpenAI.Jason

  @moduledoc """
  Another web search action.

  ## Fields

  * `:type` - **required** - `:other`
    The type of the object. Always `other`.
    Allowed values: `"other"`
    Default: `"other"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :other}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :other | String.t()}
  defstruct [:type]
end
