defmodule ExOpenAI.Components.PersistedAgentToolConfigParamToolSearch do
  use ExOpenAI.Jason

  @moduledoc """
  Discovers deferred function tools and loads them into the model context.

  ## Fields

  * `:type` - **required** - `:tool_search`
    The type of the object. Always `tool_search`.
    Allowed values: `"tool_search"`
    Default: `"tool_search"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :tool_search}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :tool_search | String.t()}
  defstruct [:type]
end
