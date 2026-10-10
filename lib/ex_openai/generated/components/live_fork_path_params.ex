defmodule ExOpenAI.Components.LiveForkPathParams do
  use ExOpenAI.Jason

  @moduledoc """
  Identifies the stored Live session whose conversation and configuration are used to create a fork.

  ## Fields

  * `:session_id` - **required** - `String.t()`
    The ID of the stored Live session to fork.
  """
  @type t() :: %{__struct__: __MODULE__, session_id: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:session_id) => String.t()}
  defstruct [:session_id]
end
