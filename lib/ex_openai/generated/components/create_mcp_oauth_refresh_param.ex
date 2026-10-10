defmodule ExOpenAI.Components.CreateMcpOauthRefreshParam do
  use ExOpenAI.Jason

  @moduledoc """
  Configuration for refreshing the access token of an MCP OAuth credential.

  ## Fields

  * `:client_id` - **required** - `String.t()`
    The OAuth client ID used when requesting a new access token.
    Constraints: minLength: 0, maxLength: 1048576

  * `:refresh_token` - **required** - `String.t()`
    The refresh token to store. This secret is never returned in credential resources.
    Constraints: minLength: 0, maxLength: 1048576

  * `:resource` - **optional** - `String.t() | nil`
    The resource URI to send to the OAuth token endpoint during refresh, if required.
    Constraints: minLength: 0, maxLength: 1048576

  * `:scope` - **optional** - `String.t() | nil`
    Space-separated OAuth scopes to request during refresh, if required.
    Constraints: minLength: 0, maxLength: 1048576

  * `:token_endpoint` - **required** - `String.t()`
    The HTTPS OAuth token endpoint used to exchange the refresh token for a new access token.
    Constraints: minLength: 0, maxLength: 1048576

  * `:token_endpoint_auth` - **required** - `ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParam.t()`
    How the OAuth client authenticates to the token endpoint.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_id: String.t(),
          refresh_token: String.t(),
          resource: String.t() | nil,
          scope: String.t() | nil,
          token_endpoint: String.t(),
          token_endpoint_auth: ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParam.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:client_id) => String.t(),
              required(:refresh_token) => String.t(),
              optional(:resource) => String.t() | nil,
              optional(:scope) => String.t() | nil,
              required(:token_endpoint) => String.t(),
              required(:token_endpoint_auth) =>
                ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParam.input()
            }
  defstruct [:client_id, :refresh_token, :resource, :scope, :token_endpoint, :token_endpoint_auth]
end
