defmodule ExOpenAI.Components.CreateVaultParams do
  use ExOpenAI.Jason

  @moduledoc """
  Parameters for creating a vault to store credentials used by agent tools.

  ## Fields

  * `:metadata` - **optional** - `map() | nil`
    Key-value pairs to associate with the vault, such as an application or team identifier.

  * `:name` - **optional** - `String.t()`
    The name is trimmed before storage. It must contain 1 to 256 UTF-8 bytes after trimming.
    Constraints: minLength: 1, maxLength: 1048576
  """
  @type t() :: %{__struct__: __MODULE__, metadata: map() | nil, name: String.t() | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{optional(:metadata) => map() | nil, optional(:name) => String.t()}
  defstruct [:metadata, :name]
end
