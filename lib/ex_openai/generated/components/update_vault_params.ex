defmodule ExOpenAI.Components.UpdateVaultParams do
  use ExOpenAI.Jason

  @moduledoc """
  Fields to replace on an active vault.

  ## Fields

  * `:metadata` - **optional** - `map()`
    Replaces all metadata. Omit to leave unchanged, or pass {} to clear it. Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters.

  * `:name` - **optional** - `String.t() | nil`
    A replacement name. Omit to leave unchanged, or pass null to clear it. The name is trimmed before storage. It must contain 1 to 256 UTF-8 bytes after trimming.
    Constraints: minLength: 1, maxLength: 1048576
  """
  @type t() :: %{__struct__: __MODULE__, metadata: map() | nil, name: String.t() | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{optional(:metadata) => map(), optional(:name) => String.t() | nil}
  defstruct [:metadata, :name]
end
