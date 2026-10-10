defmodule ExOpenAI.Components.SessionInputParamAgentSessionInputToolResult do
  use ExOpenAI.Jason

  @moduledoc """
  Submits the result of a function call.

  ## Fields

  * `:call_id` - **required** - `String.t()`
    The ID of the function call.
    Constraints: minLength: 0, maxLength: 1048576

  * `:error` - **optional** - `String.t() | nil`
    The error message when the call failed.
    Constraints: minLength: 0, maxLength: 1048576

  * `:output` - **optional** - `ExOpenAI.Components.FunctionCallOutputParam.t() | nil`
    The function result when the call succeeded.

  * `:success` - **required** - `boolean()`
    Whether the function call succeeded.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that requested the function call.
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:"agent.session.input.tool_result"`
    The type of the object. Always `agent.session.input.tool_result`.
    Allowed values: `"agent.session.input.tool_result"`
    Default: `"agent.session.input.tool_result"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          call_id: String.t(),
          error: String.t() | nil,
          output: (ExOpenAI.Components.FunctionCallOutputParam.t() | nil) | nil,
          success: boolean(),
          turn_id: String.t(),
          type: :"agent.session.input.tool_result"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:call_id) => String.t(),
              optional(:error) => String.t() | nil,
              optional(:output) => ExOpenAI.Components.FunctionCallOutputParam.input() | nil,
              required(:success) => boolean(),
              required(:turn_id) => String.t(),
              required(:type) => :"agent.session.input.tool_result" | String.t()
            }
  defstruct [:call_id, :error, :output, :success, :turn_id, :type]
end
