defmodule ExOpenAI.Components.EnvironmentParamNone do
  use ExOpenAI.Jason

  @moduledoc """
  Runs the agent without an execution environment.

  ## Fields

  * `:type` - **required** - `:none`
    The type of the object. Always `none`.
    Allowed values: `"none"`
    Default: `"none"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :none}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :none | String.t()}
  defstruct [:type]
end
