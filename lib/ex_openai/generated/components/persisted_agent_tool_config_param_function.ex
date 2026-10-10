defmodule ExOpenAI.Components.PersistedAgentToolConfigParamFunction do
  use ExOpenAI.Jason

  @moduledoc """
  A function defined by the application.

  ## Fields

  * `:defer_loading` - **optional** - `boolean()`
    Whether this function is deferred and discovered through tool search. Defaults to `false`.
    Default: `false`

  * `:description` - **required** - `String.t()`
    A description of what the function does.
    Constraints: minLength: 0, maxLength: 1048576

  * `:name` - **required** - `String.t()`
    The name of the function.
    Constraints: minLength: 0, maxLength: 1048576

  * `:parameters` - **required** - `map()`
    A JSON Schema object describing the function's arguments.

  * `:type` - **required** - `:function`
    The type of the object. Always `function`.
    Allowed values: `"function"`
    Default: `"function"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          defer_loading: boolean() | nil,
          description: String.t(),
          name: String.t(),
          parameters: map(),
          type: :function
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:defer_loading) => boolean(),
              required(:description) => String.t(),
              required(:name) => String.t(),
              required(:parameters) => map(),
              required(:type) => :function | String.t()
            }
  defstruct [:defer_loading, :description, :name, :parameters, :type]
end
