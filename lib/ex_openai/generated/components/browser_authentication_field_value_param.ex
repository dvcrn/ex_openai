defmodule ExOpenAI.Components.BrowserAuthenticationFieldValueParam do
  use ExOpenAI.Jason

  @moduledoc """
  One user-entered value, including non-password fields such as an email address.

  ## Fields

  * `:field_id` - **required** - `String.t()`
    The field ID from the required action.
    Constraints: minLength: 0, maxLength: 1048576

  * `:value` - **required** - `String.t()`
    The value to enter into the registered control.
    Constraints: minLength: 0, maxLength: 16384
  """
  @type t() :: %{__struct__: __MODULE__, field_id: String.t(), value: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:field_id) => String.t(), required(:value) => String.t()}
  defstruct [:field_id, :value]
end
