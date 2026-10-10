defmodule ExOpenAI.Components.LiveMCPToolInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveMCPToolInputParam.

  ## Fields

  * `:type` - **required** - `:mcp`
    Allowed values: `"mcp"`
    Default: `"mcp"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :mcp}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :mcp | String.t()}
  defstruct [:type]
end
