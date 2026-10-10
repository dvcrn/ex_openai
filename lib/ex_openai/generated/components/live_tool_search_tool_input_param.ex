defmodule ExOpenAI.Components.LiveToolSearchToolInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveToolSearchToolInputParam.

  ## Fields

  * `:type` - **required** - `:tool_search`
    Allowed values: `"tool_search"`
    Default: `"tool_search"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :tool_search}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :tool_search | String.t()}
  defstruct [:type]
end
