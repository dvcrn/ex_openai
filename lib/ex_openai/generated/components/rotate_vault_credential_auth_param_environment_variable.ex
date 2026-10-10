defmodule ExOpenAI.Components.RotateVaultCredentialAuthParamEnvironmentVariable do
  use ExOpenAI.Jason

  @moduledoc """
  Replace the secret for an OpenAI-hosted environment credential. The environment variable name and networking configuration remain unchanged.

  ## Fields

  * `:secret_value` - **required** - `String.t()`
    The write-only replacement secret. Never returned in credential resources or supplied directly to sandbox code. Must be nonempty and must not contain carriage returns, newlines, or NUL bytes.
    Constraints: minLength: 1, maxLength: 1048576

  * `:type` - **required** - `:environment_variable`
    The type of the object. Always `environment_variable`.
    Allowed values: `"environment_variable"`
    Default: `"environment_variable"`
  """
  @type t() :: %{__struct__: __MODULE__, secret_value: String.t(), type: :environment_variable}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:secret_value) => String.t(),
              required(:type) => :environment_variable | String.t()
            }
  defstruct [:secret_value, :type]
end
