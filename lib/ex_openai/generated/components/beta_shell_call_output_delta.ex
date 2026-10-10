defmodule ExOpenAI.Components.BetaShellCallOutputDelta do
  use ExOpenAI.Jason

  @moduledoc """
  A delta of stdout/stderr emitted while a shell call was running.

  ## Fields

  * `:stderr` - **optional** - `String.t()`
    The stderr delta that was emitted.

  * `:stdout` - **optional** - `String.t()`
    The stdout delta that was emitted.
  """
  @type t() :: %{__struct__: __MODULE__, stderr: String.t() | nil, stdout: String.t() | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{optional(:stderr) => String.t(), optional(:stdout) => String.t()}
  defstruct [:stderr, :stdout]
end
