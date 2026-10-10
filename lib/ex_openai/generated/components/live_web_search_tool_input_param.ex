defmodule ExOpenAI.Components.LiveWebSearchToolInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  A web search tool available to the Live session’s Responses backend.

  ## Fields

  * `:type` - **required** - `:web_search`
    The tool type. Always `web_search`.
    Allowed values: `"web_search"`
    Default: `"web_search"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :web_search}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :web_search | String.t()}
  defstruct [:type]
end
