defmodule ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic do
  use ExOpenAI.Jason

  @moduledoc """
  Updates credentials sent using HTTP Basic authentication.

  ## Fields

  * `:client_secret` - **optional** - `String.t() | nil`
    The replacement OAuth client secret. Omit or pass `null` to keep the stored secret. This secret is never returned in resources.
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:client_secret_basic`
    The type of the object. Always `client_secret_basic`.
    Allowed values: `"client_secret_basic"`
    Default: `"client_secret_basic"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_secret: String.t() | nil,
          type: :client_secret_basic
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_secret) => String.t() | nil,
              required(:type) => :client_secret_basic | String.t()
            }
  defstruct [:client_secret, :type]
end
