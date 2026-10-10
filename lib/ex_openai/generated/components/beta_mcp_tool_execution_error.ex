defmodule ExOpenAI.Components.BetaMCPToolExecutionError do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaMCPToolExecutionError.

  ## Fields

  * `:content` - **required** - `any()`

  * `:type` - **required** - `:mcp_tool_execution_error`
    Allowed values: `"mcp_tool_execution_error"`
    Default: `"mcp_tool_execution_error"`
  """
  @type t() :: %{__struct__: __MODULE__, content: any(), type: :mcp_tool_execution_error}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) => any(),
              required(:type) => :mcp_tool_execution_error | String.t()
            }
  defstruct [:content, :type]
end
