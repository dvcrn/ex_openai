defmodule ExOpenAI.Components.EnvironmentResourceNone do
  use ExOpenAI.Jason

  @moduledoc """
  The session talks to CCA without selecting or provisioning an execution environment.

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
