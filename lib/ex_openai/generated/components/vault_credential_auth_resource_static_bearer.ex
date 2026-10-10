defmodule ExOpenAI.Components.VaultCredentialAuthResourceStaticBearer do
  use ExOpenAI.Jason

  @moduledoc """
  Metadata for a bearer-token credential, without automatic OAuth refresh.

  ## Fields

  * `:mcp_server_url` - **required** - `String.t()`
    The HTTPS MCP server URL authorized by this credential.
    Constraints: minLength: 0

  * `:type` - **required** - `:static_bearer`
    The type of the object. Always `static_bearer`.
    Allowed values: `"static_bearer"`
    Default: `"static_bearer"`
  """
  @type t() :: %{__struct__: __MODULE__, mcp_server_url: String.t(), type: :static_bearer}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:mcp_server_url) => String.t(),
              required(:type) => :static_bearer | String.t()
            }
  defstruct [:mcp_server_url, :type]
end
