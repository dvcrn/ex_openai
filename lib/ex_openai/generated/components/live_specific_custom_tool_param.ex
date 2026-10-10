defmodule ExOpenAI.Components.LiveSpecificCustomToolParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveSpecificCustomToolParam.

  ## Fields

  * `:name` - **required** - `String.t()`
    The name of the custom tool to call.

  * `:type` - **required** - `:custom`
    The tool to call. Always `custom`.
    Allowed values: `"custom"`
    Default: `"custom"`
  """
  @type t() :: %{__struct__: __MODULE__, name: String.t(), type: :custom}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:name) => String.t(), required(:type) => :custom | String.t()}
  defstruct [:name, :type]
end
