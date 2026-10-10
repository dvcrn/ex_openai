defmodule ExOpenAI.Components.FunctionCallOutputItemParam do
  use ExOpenAI.Jason

  @moduledoc """
  The output of a function tool call.

  ## Fields

  * `:call_id` - **optional** - `String.t() | nil`

  * `:caller` - **optional** - `ExOpenAI.Components.ToolCallCallerParam.t() | nil`

  * `:id` - **optional** - `String.t() | nil`

  * `:name` - **optional** - `String.t() | nil`

  * `:namespace` - **optional** - `String.t() | nil`

  * `:output` - **required** - `String.t() | list( ExOpenAI.Components.InputTextContentParam.t() | ExOpenAI.Components.InputImageContentParamAutoParam.t() | ExOpenAI.Components.InputFileContentParam.t() )`
    Text, image, or file output of the function tool call.

  * `:status` - **optional** - `ExOpenAI.Components.FunctionCallItemStatus.t() | nil`

  * `:type` - **required** - `:function_call_output`
    The type of the function tool call output. Always `function_call_output`.
    Allowed values: `"function_call_output"`
    Default: `"function_call_output"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          call_id: (String.t() | nil) | nil,
          caller: (ExOpenAI.Components.ToolCallCallerParam.t() | nil) | nil,
          id: (String.t() | nil) | nil,
          name: (String.t() | nil) | nil,
          namespace: (String.t() | nil) | nil,
          output:
            String.t()
            | list(
                (ExOpenAI.Components.InputTextContentParam.t()
                 | ExOpenAI.Components.InputImageContentParamAutoParam.t())
                | ExOpenAI.Components.InputFileContentParam.t()
              ),
          status: (ExOpenAI.Components.FunctionCallItemStatus.t() | nil) | nil,
          type: :function_call_output
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:call_id) => String.t() | nil,
              optional(:caller) => ExOpenAI.Components.ToolCallCallerParam.input() | nil,
              optional(:id) => String.t() | nil,
              optional(:name) => String.t() | nil,
              optional(:namespace) => String.t() | nil,
              required(:output) =>
                String.t()
                | list(
                    (ExOpenAI.Components.InputTextContentParam.input()
                     | ExOpenAI.Components.InputImageContentParamAutoParam.input())
                    | ExOpenAI.Components.InputFileContentParam.input()
                  ),
              optional(:status) => ExOpenAI.Components.FunctionCallItemStatus.input() | nil,
              required(:type) => :function_call_output | String.t()
            }
  defstruct [:call_id, :caller, :id, :name, :namespace, :output, :status, :type]
end
