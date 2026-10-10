defmodule ExOpenAI.Components.PersistedAgentToolConfigParamMcp do
  use ExOpenAI.Jason

  @moduledoc """
  Tools provided by a remote MCP server without stored credentials.

  ## Fields

  * `:allowed_tools` - **optional** - `list(String.t()) | nil`
    The MCP tools the agent may call. All server tools are allowed when omitted.
    Constraints: minItems: 0, maxItems: 16384

  * `:connection_origin` - **optional** - `ExOpenAI.Components.McpConnectionOriginParam.t() | nil`
    Selects where outbound MCP HTTP connections originate.

  * `:credential_id` - **optional** - `String.t() | nil`
    The vault credential selected for this MCP server. Optional when exactly one attached credential matches the server URL.
    Constraints: minLength: 0, maxLength: 1048576

  * `:request_metadata` - **optional** - `map() | nil`
    Metadata included with requests to this MCP server.

  * `:required` - **optional** - `boolean()`
    Whether this MCP server must initialize before the first turn. Defaults to `false`.
    Default: `false`

  * `:server_label` - **required** - `String.t()`
    A label used to identify the MCP server in tool calls.
    Constraints: minLength: 0, maxLength: 1048576

  * `:transport` - **required** - `ExOpenAI.Components.PersistedMcpTransportConfigParam.t()`
    The credential-free transport used to connect to the MCP server.

  * `:type` - **required** - `:mcp`
    The type of the object. Always `mcp`.
    Allowed values: `"mcp"`
    Default: `"mcp"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          allowed_tools: list(String.t()) | nil,
          connection_origin: (ExOpenAI.Components.McpConnectionOriginParam.t() | nil) | nil,
          credential_id: String.t() | nil,
          request_metadata: map() | nil,
          required: boolean() | nil,
          server_label: String.t(),
          transport: ExOpenAI.Components.PersistedMcpTransportConfigParam.t(),
          type: :mcp
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:allowed_tools) => list(String.t()) | nil,
              optional(:connection_origin) =>
                ExOpenAI.Components.McpConnectionOriginParam.input() | nil,
              optional(:credential_id) => String.t() | nil,
              optional(:request_metadata) => map() | nil,
              optional(:required) => boolean(),
              required(:server_label) => String.t(),
              required(:transport) =>
                ExOpenAI.Components.PersistedMcpTransportConfigParam.input(),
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
