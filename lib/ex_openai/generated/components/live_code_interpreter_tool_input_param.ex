defmodule ExOpenAI.Components.LiveCodeInterpreterToolInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveCodeInterpreterToolInputParam.

  ## Fields

  * `:type` - **required** - `:code_interpreter`
    Allowed values: `"code_interpreter"`
    Default: `"code_interpreter"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :code_interpreter}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :code_interpreter | String.t()}
  defstruct [:type]
end
