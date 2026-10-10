defmodule ExOpenAI.Components.RotateMcpOauthRefreshParam do
  use ExOpenAI.Jason

  @moduledoc """
  Updates to an MCP credential's existing OAuth refresh configuration.

  ## Fields

  * `:refresh_token` - **optional** - `String.t() | nil`
    The replacement refresh token. Omit or pass `null` to keep the stored token. This secret is never returned in resources.
    Constraints: minLength: 0, maxLength: 1048576

  * `:scope` - **optional** - `String.t() | nil`
    Replacement space-separated OAuth scopes for refresh requests. Omit to keep the scopes, or pass `null` to stop sending a scope parameter.
    Constraints: minLength: 0, maxLength: 1048576

  * `:token_endpoint_auth` - **optional** - `ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParam.t() | nil`
    Client-secret updates for the existing token endpoint authentication method.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          refresh_token: String.t() | nil,
          scope: String.t() | nil,
          token_endpoint_auth:
            (ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParam.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:refresh_token) => String.t() | nil,
              optional(:scope) => String.t() | nil,
              optional(:token_endpoint_auth) =>
                ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParam.input() | nil
            }
  defstruct [:refresh_token, :scope, :token_endpoint_auth]
end
