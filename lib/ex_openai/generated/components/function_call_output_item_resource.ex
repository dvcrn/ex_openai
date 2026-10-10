defmodule ExOpenAI.Components.FunctionCallOutputItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  The result supplied for a function call.

  ## Fields

  * `:call_id` - **required** - `String.t()`
    The ID of the function call that produced this output.
    Constraints: minLength: 0

  * `:error` - **required** - `String.t() | nil`
    The error message, if the call failed.
    Constraints: minLength: 0

  * `:id` - **required** - `String.t()`
    The ID of the function call output item.
    Constraints: minLength: 0

  * `:output` - **required** - `ExOpenAI.Components.FunctionCallOutputResource.t() | nil`
    The function result, if the call succeeded.

  * `:status` - **required** - `ExOpenAI.Components.FunctionCallStatusResource.t()`
    The status of the function call.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:function_call_output`
    The item type. Always `function_call_output`.
    Allowed values: `"function_call_output"`
    Default: `"function_call_output"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          call_id: String.t(),
          error: String.t() | nil,
          id: String.t(),
          output: ExOpenAI.Components.FunctionCallOutputResource.t() | nil,
          status: ExOpenAI.Components.FunctionCallStatusResource.t(),
          turn_id: String.t(),
          type: :function_call_output
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:call_id) => String.t(),
              required(:error) => String.t() | nil,
              required(:id) => String.t(),
              required(:output) => ExOpenAI.Components.FunctionCallOutputResource.input() | nil,
              required(:status) => ExOpenAI.Components.FunctionCallStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :function_call_output | String.t()
            }
  defstruct [:call_id, :error, :id, :output, :status, :turn_id, :type]
end
