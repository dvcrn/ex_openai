defmodule ExOpenAI.Components.FunctionCallItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A function call produced by the agent.

  ## Fields

  * `:arguments` - **required** - `any()`
    The arguments to pass to the function.

  * `:call_id` - **required** - `String.t()`
    The ID used to submit the function result.
    Constraints: minLength: 0

  * `:id` - **required** - `String.t()`
    The ID of the function call item.
    Constraints: minLength: 0

  * `:name` - **required** - `String.t()`
    The name of the function to call.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.FunctionCallStatusResource.t()`
    The status of the function call.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:function_call`
    The item type. Always `function_call`.
    Allowed values: `"function_call"`
    Default: `"function_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          arguments: any(),
          call_id: String.t(),
          id: String.t(),
          name: String.t(),
          status: ExOpenAI.Components.FunctionCallStatusResource.t(),
          turn_id: String.t(),
          type: :function_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:arguments) => any(),
              required(:call_id) => String.t(),
              required(:id) => String.t(),
              required(:name) => String.t(),
              required(:status) => ExOpenAI.Components.FunctionCallStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :function_call | String.t()
            }
  defstruct [:arguments, :call_id, :id, :name, :status, :turn_id, :type]
end
