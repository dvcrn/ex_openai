defmodule ExOpenAI.Components.SessionRequiredActionResourceFunctionCall do
  use ExOpenAI.Jason

  @moduledoc """
  Run a function tool and submit its result.

  ## Fields

  * `:arguments` - **required** - `any()`
    The arguments supplied by the model.

  * `:call_id` - **required** - `String.t()`
    The ID to include when submitting the function result.
    Constraints: minLength: 0

  * `:name` - **required** - `String.t()`
    The function name.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that requested the function call.
    Constraints: minLength: 0

  * `:type` - **required** - `:function_call`
    The type of the object. Always `function_call`.
    Allowed values: `"function_call"`
    Default: `"function_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          arguments: any(),
          call_id: String.t(),
          name: String.t(),
          turn_id: String.t(),
          type: :function_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:arguments) => any(),
              required(:call_id) => String.t(),
              required(:name) => String.t(),
              required(:turn_id) => String.t(),
              required(:type) => :function_call | String.t()
            }
  defstruct [:arguments, :call_id, :name, :turn_id, :type]
end
