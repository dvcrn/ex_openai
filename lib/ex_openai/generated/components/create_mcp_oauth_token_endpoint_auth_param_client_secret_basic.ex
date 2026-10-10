defmodule ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic do
  use ExOpenAI.Jason

  @moduledoc """
  Sends the client ID and secret using HTTP Basic authentication.

  ## Fields

  * `:client_secret` - **required** - `String.t()`
    The OAuth client secret to store. Never returned in credential resources.
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:client_secret_basic`
    The type of the object. Always `client_secret_basic`.
    Allowed values: `"client_secret_basic"`
    Default: `"client_secret_basic"`
  """
  @type t() :: %{__struct__: __MODULE__, client_secret: String.t(), type: :client_secret_basic}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:client_secret) => String.t(),
              required(:type) => :client_secret_basic | String.t()
            }
  defstruct [:client_secret, :type]
end
