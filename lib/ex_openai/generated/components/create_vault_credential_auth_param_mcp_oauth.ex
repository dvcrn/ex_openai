defmodule ExOpenAI.Components.CreateVaultCredentialAuthParamMcpOauth do
  use ExOpenAI.Jason

  @moduledoc """
  An OAuth credential for an HTTPS MCP destination.

  ## Fields

  * `:access_token` - **required** - `String.t()`
    A write-only OAuth access token; never returned by credential resources.
    Constraints: minLength: 0, maxLength: 1048576

  * `:expires_at` - **optional** - `String.t() | nil`
    When the OAuth access token expires, as an RFC 3339 timestamp, if known.
    Constraints: minLength: 0, maxLength: 1048576

  * `:mcp_server_url` - **required** - `String.t()`
    The HTTPS MCP server URL authorized by this credential.
    Constraints: minLength: 0, maxLength: 1048576

  * `:refresh` - **optional** - `ExOpenAI.Components.CreateMcpOauthRefreshParam.t() | nil`
    Optional refresh configuration for an HTTPS OAuth token endpoint.

  * `:type` - **required** - `:mcp_oauth`
    The type of the object. Always `mcp_oauth`.
    Allowed values: `"mcp_oauth"`
    Default: `"mcp_oauth"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          access_token: String.t(),
          expires_at: String.t() | nil,
          mcp_server_url: String.t(),
          refresh: (ExOpenAI.Components.CreateMcpOauthRefreshParam.t() | nil) | nil,
          type: :mcp_oauth
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:access_token) => String.t(),
              optional(:expires_at) => String.t() | nil,
              required(:mcp_server_url) => String.t(),
              optional(:refresh) => ExOpenAI.Components.CreateMcpOauthRefreshParam.input() | nil,
              required(:type) => :mcp_oauth | String.t()
            }
  defstruct [:access_token, :expires_at, :mcp_server_url, :refresh, :type]
end
