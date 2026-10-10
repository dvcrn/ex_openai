defmodule ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamClientSecretPost do
  use ExOpenAI.Jason

  @moduledoc """
  Sends the client ID and secret in the token request body.

  ## Fields

  * `:client_secret` - **required** - `String.t()`
    The OAuth client secret to store. Never returned in credential resources.
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:client_secret_post`
    The type of the object. Always `client_secret_post`.
    Allowed values: `"client_secret_post"`
    Default: `"client_secret_post"`
  """
  @type t() :: %{__struct__: __MODULE__, client_secret: String.t(), type: :client_secret_post}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:client_secret) => String.t(),
              required(:type) => :client_secret_post | String.t()
            }
  defstruct [:client_secret, :type]
end
