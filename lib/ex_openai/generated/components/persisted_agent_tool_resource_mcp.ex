defmodule ExOpenAI.Components.PersistedAgentToolResourceMcp do
  use ExOpenAI.Jason

  @moduledoc """
  Tools provided by a remote MCP server without stored credentials.

  ## Fields

  * `:allowed_tools` - **required** - `list(String.t()) | nil`
    The MCP tools the agent may call, or null when all server tools are allowed.
    Constraints: minItems: 0, maxItems: 2000

  * `:connection_origin` - **required** - `ExOpenAI.Components.McpConnectionOriginResource.t()`
    Where outbound MCP HTTP connections originate.

  * `:credential_id` - **required** - `String.t() | nil`
    The vault credential selected for this MCP server, if any.
    Constraints: minLength: 0

  * `:request_metadata` - **required** - `map()`
    Metadata included with requests to this MCP server.

  * `:required` - **required** - `boolean()`
    Whether this MCP server must initialize before the first turn.

  * `:server_label` - **required** - `String.t()`
    A label used to identify the MCP server in tool calls.
    Constraints: minLength: 0

  * `:transport` - **required** - `ExOpenAI.Components.PersistedMcpTransportResource.t()`
    The credential-free transport used to connect to the MCP server.

  * `:type` - **required** - `:mcp`
    The type of the object. Always `mcp`.
    Allowed values: `"mcp"`
    Default: `"mcp"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          allowed_tools: list(String.t()) | nil,
          connection_origin: ExOpenAI.Components.McpConnectionOriginResource.t(),
          credential_id: String.t() | nil,
          request_metadata: map(),
          required: boolean(),
          server_label: String.t(),
          transport: ExOpenAI.Components.PersistedMcpTransportResource.t(),
          type: :mcp
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:allowed_tools) => list(String.t()) | nil,
              required(:connection_origin) =>
                ExOpenAI.Components.McpConnectionOriginResource.input(),
              required(:credential_id) => String.t() | nil,
              required(:request_metadata) => map(),
              required(:required) => boolean(),
              required(:server_label) => String.t(),
              required(:transport) => ExOpenAI.Components.PersistedMcpTransportResource.input(),
              required(:type) => :mcp | String.t()
            }
  defstruct [
    :allowed_tools,
    :connection_origin,
    :credential_id,
    :request_metadata,
    :required,
    :server_label,
    :transport,
    :type
  ]
end
