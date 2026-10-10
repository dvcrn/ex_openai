defmodule ExOpenAI.Components.DeletedVaultResource do
  use ExOpenAI.Jason

  @moduledoc """
  Confirmation that a vault was deleted.

  ## Fields

  * `:deleted` - **required** - `boolean()`
    Whether the resource was deleted. Always `true`.

  * `:id` - **required** - `String.t()`
    The ID of the deleted vault.
    Constraints: minLength: 0

  * `:object` - **required** - `:"vault.deleted"`
    The object type. Always `vault.deleted`.
    Allowed values: `"vault.deleted"`
    Default: `"vault.deleted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          deleted: boolean(),
          id: String.t(),
          object: :"vault.deleted"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:deleted) => boolean(),
              required(:id) => String.t(),
              required(:object) => :"vault.deleted" | String.t()
            }
  defstruct [:deleted, :id, :object]
end
