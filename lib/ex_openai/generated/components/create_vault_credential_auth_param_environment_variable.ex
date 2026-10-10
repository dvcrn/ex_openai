defmodule ExOpenAI.Components.CreateVaultCredentialAuthParamEnvironmentVariable do
  use ExOpenAI.Jason

  @moduledoc """
  An HTTP credential for OpenAI-hosted environments only. The sandbox receives an environment variable containing a placeholder, not the secret. Use the placeholder unchanged in outgoing requests. The egress proxy replaces the placeholder with the secret for allowed HTTPS destinations on ports 443 and 8443. Sandbox code cannot read the real secret or use it for local computation, such as signing a request.

  ## Fields

  * `:networking` - **required** - `ExOpenAI.Components.VaultCredentialNetworkingParam.t()`
    The destinations where the proxy can substitute this secret. The environment network policy must also allow them.

  * `:secret_name` - **required** - `String.t()`
    The environment variable name that receives the placeholder, such as `SERVICE_API_KEY`. Use ASCII letters, digits, and underscores, starting with a letter or underscore. Names starting with `CODEX_` and managed proxy or certificate variable names are reserved.
    Constraints: minLength: 1, maxLength: 1048576

  * `:secret_value` - **required** - `String.t()`
    The write-only secret to store. Never returned in credential resources or supplied directly to sandbox code. Must be nonempty and must not contain carriage returns, newlines, or NUL bytes.
    Constraints: minLength: 1, maxLength: 1048576

  * `:type` - **required** - `:environment_variable`
    The type of the object. Always `environment_variable`.
    Allowed values: `"environment_variable"`
    Default: `"environment_variable"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          networking: ExOpenAI.Components.VaultCredentialNetworkingParam.t(),
          secret_name: String.t(),
          secret_value: String.t(),
          type: :environment_variable
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:networking) => ExOpenAI.Components.VaultCredentialNetworkingParam.input(),
              required(:secret_name) => String.t(),
              required(:secret_value) => String.t(),
              required(:type) => :environment_variable | String.t()
            }
  defstruct [:networking, :secret_name, :secret_value, :type]
end
