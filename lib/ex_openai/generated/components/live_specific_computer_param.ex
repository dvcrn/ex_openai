defmodule ExOpenAI.Components.LiveSpecificComputerParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveSpecificComputerParam.

  ## Fields

  * `:type` - **required** - `:computer`
    The tool to call. Always `computer`.
    Allowed values: `"computer"`
    Default: `"computer"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :computer}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :computer | String.t()}
  defstruct [:type]
end
