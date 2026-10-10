defmodule ExOpenAI.Components.SetupCommandParam do
  use ExOpenAI.Jason

  @moduledoc """
  A confidential setup command executed before the hosted agent starts.

  ## Fields

  * `:command` - **required** - `String.t()`
    The shell command to execute.
    Constraints: minLength: 0, maxLength: 65536

  * `:cwd` - **optional** - `String.t() | nil`
    The absolute working directory. Defaults to `/workspace`.
    Constraints: minLength: 0, maxLength: 4096
  """
  @type t() :: %{__struct__: __MODULE__, command: String.t(), cwd: String.t() | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:command) => String.t(), optional(:cwd) => String.t() | nil}
  defstruct [:command, :cwd]
end
