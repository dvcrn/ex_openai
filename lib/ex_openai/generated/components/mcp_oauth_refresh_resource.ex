defmodule ExOpenAI.Components.McpOauthRefreshResource do
  use ExOpenAI.Jason

  @moduledoc """
  Configuration used to refresh an MCP OAuth access token, excluding secret values.

  ## Fields

  * `:client_id` - **required** - `String.t()`
    The OAuth client ID used when requesting a new access token.
    Constraints: minLength: 0

  * `:resource` - **required** - `String.t() | nil`
    The resource URI sent to the OAuth token endpoint during refresh, if configured.
    Constraints: minLength: 0

  * `:scope` - **required** - `String.t() | nil`
    Space-separated OAuth scopes requested during refresh, if configured.
    Constraints: minLength: 0

  * `:token_endpoint` - **required** - `String.t()`
    The HTTPS OAuth token endpoint used for refresh.
    Constraints: minLength: 0

  * `:token_endpoint_auth` - **required** - `ExOpenAI.Components.McpOauthTokenEndpointAuthResource.t()`
    How the OAuth client authenticates to the token endpoint, excluding its client secret.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_id: String.t(),
          resource: String.t() | nil,
          scope: String.t() | nil,
          token_endpoint: String.t(),
          token_endpoint_auth: ExOpenAI.Components.McpOauthTokenEndpointAuthResource.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:client_id) => String.t(),
              required(:resource) => String.t() | nil,
              required(:scope) => String.t() | nil,
              required(:token_endpoint) => String.t(),
              required(:token_endpoint_auth) =>
                ExOpenAI.Components.McpOauthTokenEndpointAuthResource.input()
            }
  defstruct [:client_id, :resource, :scope, :token_endpoint, :token_endpoint_auth]
end
