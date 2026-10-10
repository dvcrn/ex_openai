defmodule ExOpenAI.Components.VaultCredentialAuthResourceEnvironmentVariable do
  use ExOpenAI.Jason

  @moduledoc """
  Metadata for an HTTP credential used only in OpenAI-hosted environments. Sandbox code receives a placeholder. The proxy substitutes the secret for allowed HTTPS destinations on ports 443 and 8443. The real secret is not available to sandbox code for local computation and is never returned in this resource.

  ## Fields

  * `:networking` - **required** - `ExOpenAI.Components.VaultCredentialNetworkingResource.t()`
    The destinations where the proxy can substitute the secret, subject to the environment network policy.

  * `:secret_name` - **required** - `String.t()`
    The environment variable name that receives the placeholder in the sandbox.
    Constraints: minLength: 0

  * `:type` - **required** - `:environment_variable`
    The type of the object. Always `environment_variable`.
    Allowed values: `"environment_variable"`
    Default: `"environment_variable"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          networking: ExOpenAI.Components.VaultCredentialNetworkingResource.t(),
          secret_name: String.t(),
          type: :environment_variable
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:networking) =>
                ExOpenAI.Components.VaultCredentialNetworkingResource.input(),
              required(:secret_name) => String.t(),
              required(:type) => :environment_variable | String.t()
            }
  defstruct [:networking, :secret_name, :type]
end
