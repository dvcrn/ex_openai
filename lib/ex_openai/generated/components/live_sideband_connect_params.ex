defmodule ExOpenAI.Components.LiveSidebandConnectParams do
  use ExOpenAI.Jason

  @moduledoc """
  Connection options for a sideband WebSocket attached to an existing Live session.

  ## Fields

  * `:graceful_close` - **optional** - `boolean()`
    Opt in to the graceful WebSocket closing handshake when the session ends. The server may also enable this behavior by default.
  """
  @type t() :: %{__struct__: __MODULE__, graceful_close: boolean() | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{optional(:graceful_close) => boolean()}
  defstruct [:graceful_close]
end
