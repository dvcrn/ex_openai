defmodule ExOpenAI.Components.Beta_MisalignmentSteer do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema Beta_MisalignmentSteer.

  ## Fields

  * `:message` - **required** - `String.t()`
    The public continuation instruction.
  """
  @type t() :: %{__struct__: __MODULE__, message: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:message) => String.t()}
  defstruct [:message]
end
