defmodule ExOpenAI.Components.BrowserAuthenticationOptionResource do
  use ExOpenAI.Jason

  @moduledoc """
  A sign-in method and the fields that belong to it.

  ## Fields

  * `:field_ids` - **required** - `list(String.t())`
    IDs from the registered fields that this method accepts.
    Constraints: minItems: 0, maxItems: 2000

  * `:id` - **required** - `String.t()`
    The option ID to submit as selected_option.
    Constraints: minLength: 0

  * `:label` - **required** - `String.t()`
    The method label to display.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          field_ids: list(String.t()),
          id: String.t(),
          label: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:field_ids) => list(String.t()),
              required(:id) => String.t(),
              required(:label) => String.t()
            }
  defstruct [:field_ids, :id, :label]
end
