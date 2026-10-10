defmodule ExOpenAI.Components.DeletedVaultCredentialResource do
  use ExOpenAI.Jason

  @moduledoc """
  Confirmation that a vault credential was deleted.

  ## Fields

  * `:deleted` - **required** - `boolean()`
    Whether the resource was deleted. Always `true`.

  * `:id` - **required** - `String.t()`
    The ID of the deleted credential.
    Constraints: minLength: 0

  * `:object` - **required** - `:"vault.credential.deleted"`
    The object type. Always `vault.credential.deleted`.
    Allowed values: `"vault.credential.deleted"`
    Default: `"vault.credential.deleted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          deleted: boolean(),
          id: String.t(),
          object: :"vault.credential.deleted"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:deleted) => boolean(),
              required(:id) => String.t(),
              required(:object) => :"vault.credential.deleted" | String.t()
            }
  defstruct [:deleted, :id, :object]
end
