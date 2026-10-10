defmodule :"Elixir.ExOpenAI.Components.session" do
  use ExOpenAI.Jason

  @moduledoc """
  The newly created Live session. Use its ID for session controls and sideband connections.

  ## Fields

  * `:id` - **required** - `String.t()`
    Opaque session identifier. Preserve the returned value unchanged, including its prefix.
  """
  @type t() :: %{__struct__: __MODULE__, id: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:id) => String.t()}
  defstruct [:id]
end
