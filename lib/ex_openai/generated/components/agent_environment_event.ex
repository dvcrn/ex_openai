defmodule ExOpenAI.Components.AgentEnvironmentEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Identifies the environment whose lifecycle changed.

  ## Fields

  * `:id` - **required** - `String.t()`
    The ID of the environment.
    Constraints: minLength: 0
  """
  @type t() :: %{__struct__: __MODULE__, id: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:id) => String.t()}
  defstruct [:id]
end
