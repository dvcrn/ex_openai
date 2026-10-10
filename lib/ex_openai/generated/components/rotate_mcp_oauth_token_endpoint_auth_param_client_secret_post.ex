defmodule ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParamClientSecretPost do
  use ExOpenAI.Jason

  @moduledoc """
  Updates credentials sent in the token request body.

  ## Fields

  * `:client_secret` - **optional** - `String.t() | nil`
    The replacement OAuth client secret. Omit or pass `null` to keep the stored secret. This secret is never returned in resources.
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:client_secret_post`
    The type of the object. Always `client_secret_post`.
    Allowed values: `"client_secret_post"`
    Default: `"client_secret_post"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_secret: String.t() | nil,
          type: :client_secret_post
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_secret) => String.t() | nil,
              required(:type) => :client_secret_post | String.t()
            }
  defstruct [:client_secret, :type]
end
