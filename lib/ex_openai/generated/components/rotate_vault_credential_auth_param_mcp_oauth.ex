defmodule ExOpenAI.Components.RotateVaultCredentialAuthParamMcpOauth do
  use ExOpenAI.Jason

  @moduledoc """
  Rotate an OAuth credential for an HTTPS MCP destination.

  ## Fields

  * `:access_token` - **optional** - `String.t() | nil`
    A write-only replacement OAuth access token.
    Constraints: minLength: 0, maxLength: 1048576

  * `:expires_at` - **optional** - `String.t() | nil`
    The replacement expiry as an RFC 3339 timestamp, or `null` to clear it. Omitting this field preserves the expiry unless a new access token is supplied, in which case the expiry is cleared.
    Constraints: minLength: 0, maxLength: 1048576

  * `:refresh` - **optional** - `ExOpenAI.Components.RotateMcpOauthRefreshParam.t() | nil`
    Optional write-only refresh-token and client-secret updates.

  * `:type` - **required** - `:mcp_oauth`
    The type of the object. Always `mcp_oauth`.
    Allowed values: `"mcp_oauth"`
    Default: `"mcp_oauth"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          access_token: String.t() | nil,
          expires_at: String.t() | nil,
          refresh: (ExOpenAI.Components.RotateMcpOauthRefreshParam.t() | nil) | nil,
          type: :mcp_oauth
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:access_token) => String.t() | nil,
              optional(:expires_at) => String.t() | nil,
              optional(:refresh) => ExOpenAI.Components.RotateMcpOauthRefreshParam.input() | nil,
              required(:type) => :mcp_oauth | String.t()
            }
  defstruct [:access_token, :expires_at, :refresh, :type]
end
