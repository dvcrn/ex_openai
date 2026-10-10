defmodule ExOpenAI.Components.CreateVaultCredentialParams do
  use ExOpenAI.Jason

  @moduledoc """
  Parameters for storing a credential for an MCP server or an OpenAI-hosted environment.

  ## Fields

  * `:auth` - **required** - `ExOpenAI.Components.CreateVaultCredentialAuthParam.t()`
    The authentication method and write-only secret values to store.

  * `:metadata` - **optional** - `map()`
    Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters. Defaults to an empty map.

  * `:name` - **required** - `String.t()`
    The name is trimmed before storage. It must contain 1 to 256 UTF-8 bytes after trimming.
    Constraints: minLength: 1, maxLength: 1048576
  """
  @type t() :: %{
          __struct__: __MODULE__,
          auth: ExOpenAI.Components.CreateVaultCredentialAuthParam.t(),
          metadata: map() | nil,
          name: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:auth) => ExOpenAI.Components.CreateVaultCredentialAuthParam.input(),
              optional(:metadata) => map(),
              required(:name) => String.t()
            }
  defstruct [:auth, :metadata, :name]
end
