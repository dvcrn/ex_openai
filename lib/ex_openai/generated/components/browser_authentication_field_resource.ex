defmodule ExOpenAI.Components.BrowserAuthenticationFieldResource do
  use ExOpenAI.Jason

  @moduledoc """
  A control in a registered browser-login form.

  ## Fields

  * `:id` - **required** - `String.t()`
    The field ID to submit as field_id in a fields entry.
    Constraints: minLength: 0

  * `:label` - **required** - `String.t()`
    The label to display beside the control.
    Constraints: minLength: 0

  * `:required` - **required** - `boolean()`
    Whether this control requires a nonempty value.

  * `:type` - **required** - `String.t()`
    The rendering type, such as email, password, or text.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          id: String.t(),
          label: String.t(),
          required: boolean(),
          type: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:id) => String.t(),
              required(:label) => String.t(),
              required(:required) => boolean(),
              required(:type) => String.t()
            }
  defstruct [:id, :label, :required, :type]
end
