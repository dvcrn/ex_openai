defmodule ExOpenAI.Components.LiveConnectParams do
  use ExOpenAI.Jason

  @moduledoc """
  Primary Live WebSocket connections accept no query parameters. Supply the model and startup configuration in the first session.start event.
  """
  @type t() :: %{__struct__: __MODULE__}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | map()
  defstruct []
end
