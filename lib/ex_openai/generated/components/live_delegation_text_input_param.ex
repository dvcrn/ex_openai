defmodule ExOpenAI.Components.LiveDelegationTextInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  Text generation options for the Live session’s Responses backend.

  ## Fields

  * `:verbosity` - **optional** - `ExOpenAI.Components.LiveTextVerbosity.t() | nil`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          verbosity: (ExOpenAI.Components.LiveTextVerbosity.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{optional(:verbosity) => ExOpenAI.Components.LiveTextVerbosity.input() | nil}
  defstruct [:verbosity]
end
