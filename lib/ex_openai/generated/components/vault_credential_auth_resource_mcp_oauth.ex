defmodule ExOpenAI.Components.VaultCredentialAuthResourceMcpOauth do
  use ExOpenAI.Jason

  @moduledoc """
  Public metadata for an OAuth credential; tokens and client secrets are never returned.

  ## Fields

  * `:expires_at` - **required** - `String.t() | nil`
    When the OAuth access token expires, as an RFC 3339 timestamp, if known.
    Constraints: minLength: 0

  * `:mcp_server_url` - **required** - `String.t()`
    The HTTPS MCP server URL authorized by this credential.
    Constraints: minLength: 0

  * `:refresh` - **required** - `ExOpenAI.Components.McpOauthRefreshResource.t() | nil`
    Public refresh metadata without refresh tokens or OAuth client secrets.

  * `:type` - **required** - `:mcp_oauth`
    The type of the object. Always `mcp_oauth`.
    Allowed values: `"mcp_oauth"`
    Default: `"mcp_oauth"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          expires_at: String.t() | nil,
          mcp_server_url: String.t(),
          refresh: ExOpenAI.Components.McpOauthRefreshResource.t() | nil,
          type: :mcp_oauth
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:expires_at) => String.t() | nil,
              required(:mcp_server_url) => String.t(),
              required(:refresh) => ExOpenAI.Components.McpOauthRefreshResource.input() | nil,
              required(:type) => :mcp_oauth | String.t()
            }
  defstruct [:expires_at, :mcp_server_url, :refresh, :type]
end
