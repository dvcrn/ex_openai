defmodule ExOpenAI.Components.VaultResource do
  use ExOpenAI.Jason

  @moduledoc """
  A collection of credentials for MCP servers and OpenAI-hosted environments.

  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the vault was created.
    Format: `int64`

  * `:id` - **required** - `String.t()`
    The ID of the vault.
    Constraints: minLength: 0

  * `:metadata` - **required** - `map()`
    Key-value pairs associated with the vault, such as an application or team identifier.

  * `:name` - **required** - `String.t() | nil`
    The human-readable name of the vault, if set.
    Constraints: minLength: 0

  * `:object` - **required** - `:vault`
    The object type. Always `vault`.
    Allowed values: `"vault"`
    Default: `"vault"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          id: String.t(),
          metadata: map(),
          name: String.t() | nil,
          object: :vault
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:id) => String.t(),
              required(:metadata) => map(),
              required(:name) => String.t() | nil,
              required(:object) => :vault | String.t()
            }
  defstruct [:created_at, :id, :metadata, :name, :object]
end
