defmodule ExOpenAI.Components.RotateVaultCredentialAuthParamStaticBearer do
  use ExOpenAI.Jason

  @moduledoc """
  Replace the bearer token for the credential's MCP server.

  ## Fields

  * `:token` - **required** - `String.t()`
    The replacement bearer token. This secret is never returned in credential resources.
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:static_bearer`
    The type of the object. Always `static_bearer`.
    Allowed values: `"static_bearer"`
    Default: `"static_bearer"`
  """
  @type t() :: %{__struct__: __MODULE__, token: String.t(), type: :static_bearer}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:token) => String.t(), required(:type) => :static_bearer | String.t()}
  defstruct [:token, :type]
end
