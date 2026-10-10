defmodule ExOpenAI.Components.LiveFunctionToolInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  A function tool available to the Responses backend when the Live model delegates a task.

  ## Fields

  * `:description` - **optional** - `String.t() | nil`

  * `:name` - **required** - `String.t()`
    The name the delegated Responses model uses when calling this function.

  * `:parameters` - **optional** - `map() | nil`

  * `:strict` - **optional** - `boolean() | nil`

  * `:type` - **required** - `:function`
    The tool type. Always `function`.
    Allowed values: `"function"`
    Default: `"function"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          description: (String.t() | nil) | nil,
          name: String.t(),
          parameters: (map() | nil) | nil,
          strict: (boolean() | nil) | nil,
          type: :function
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:description) => String.t() | nil,
              required(:name) => String.t(),
              optional(:parameters) => map() | nil,
              optional(:strict) => boolean() | nil,
              required(:type) => :function | String.t()
            }
  defstruct [:description, :name, :parameters, :strict, :type]
end
