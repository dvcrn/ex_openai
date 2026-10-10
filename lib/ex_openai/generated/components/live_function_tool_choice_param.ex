defmodule ExOpenAI.Components.LiveFunctionToolChoiceParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveFunctionToolChoiceParam.

  ## Fields

  * `:name` - **required** - `String.t()`
    The name of the function tool to call.

  * `:type` - **required** - `:function`
    The tool to call. Always `function`.
    Allowed values: `"function"`
    Default: `"function"`
  """
  @type t() :: %{__struct__: __MODULE__, name: String.t(), type: :function}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:name) => String.t(), required(:type) => :function | String.t()}
  defstruct [:name, :type]
end
