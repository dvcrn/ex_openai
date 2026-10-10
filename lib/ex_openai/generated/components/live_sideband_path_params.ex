defmodule ExOpenAI.Components.LiveSidebandPathParams do
  use ExOpenAI.Jason

  @moduledoc """
  Identifies the Live session to observe and control through a sideband WebSocket.

  ## Fields

  * `:session_id` - **required** - `String.t()`
    The ID of the existing Live session to attach to.
  """
  @type t() :: %{__struct__: __MODULE__, session_id: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:session_id) => String.t()}
  defstruct [:session_id]
end
