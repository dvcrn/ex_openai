defmodule ExOpenAI.Components.McpCallItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A call to a tool on an MCP server.

  ## Fields

  * `:arguments` - **required** - `any()`
    The arguments passed to the MCP tool.

  * `:error` - **required** - `any() | nil`
    The error returned by the MCP tool, if any.

  * `:id` - **required** - `String.t()`
    The ID of the MCP call item.
    Constraints: minLength: 0

  * `:name` - **required** - `String.t()`
    The name of the MCP tool.
    Constraints: minLength: 0

  * `:output` - **required** - `any() | nil`
    The output returned by the MCP tool, if any.

  * `:server_label` - **required** - `String.t()`
    The label of the MCP server.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.FunctionCallStatusResource.t()`
    The status of the MCP tool call.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:mcp_call`
    The item type. Always `mcp_call`.
    Allowed values: `"mcp_call"`
    Default: `"mcp_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          arguments: any(),
          error: any() | nil,
          id: String.t(),
          name: String.t(),
          output: any() | nil,
          server_label: String.t(),
          status: ExOpenAI.Components.FunctionCallStatusResource.t(),
          turn_id: String.t(),
          type: :mcp_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:arguments) => any(),
              required(:error) => any() | nil,
              required(:id) => String.t(),
              required(:name) => String.t(),
              required(:output) => any() | nil,
              required(:server_label) => String.t(),
              required(:status) => ExOpenAI.Components.FunctionCallStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :mcp_call | String.t()
            }
  defstruct [:arguments, :error, :id, :name, :output, :server_label, :status, :turn_id, :type]
end
