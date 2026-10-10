defmodule ExOpenAI.Components.VaultCredentialResource do
  use ExOpenAI.Jason

  @moduledoc """
  Metadata for a stored credential. Secret values are never returned.

  ## Fields

  * `:auth` - **required** - `ExOpenAI.Components.VaultCredentialAuthResource.t()`
    The authentication method and non-secret configuration of the credential.

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the credential was created.
    Format: `int64`

  * `:id` - **required** - `String.t()`
    The ID of the credential.
    Constraints: minLength: 0

  * `:metadata` - **required** - `map()`
    Application-defined key-value pairs associated with this credential.

  * `:name` - **required** - `String.t()`
    The human-readable name of the credential.
    Constraints: minLength: 0

  * `:object` - **required** - `:"vault.credential"`
    The object type. Always `vault.credential`.
    Allowed values: `"vault.credential"`
    Default: `"vault.credential"`

  * `:updated_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the credential was last updated.
    Format: `int64`

  * `:vault_id` - **required** - `String.t()`
    The ID of the vault containing this credential.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          auth: ExOpenAI.Components.VaultCredentialAuthResource.t(),
          created_at: integer(),
          id: String.t(),
          metadata: map(),
          name: String.t(),
          object: :"vault.credential",
          updated_at: integer(),
          vault_id: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:auth) => ExOpenAI.Components.VaultCredentialAuthResource.input(),
              required(:created_at) => integer(),
              required(:id) => String.t(),
              required(:metadata) => map(),
              required(:name) => String.t(),
              required(:object) => :"vault.credential" | String.t(),
              required(:updated_at) => integer(),
              required(:vault_id) => String.t()
            }
  defstruct [:auth, :created_at, :id, :metadata, :name, :object, :updated_at, :vault_id]
end
