defmodule ExOpenAI.Components.BetaFunctionCallOutputItemParam do
  use ExOpenAI.Jason

  @moduledoc """
  The output of a function tool call.

  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.Beta_AgentTagParam.t() | nil`

  * `:call_id` - **optional** - `String.t() | nil`

  * `:caller` - **optional** - `ExOpenAI.Components.BetaToolCallCallerParam.t() | nil`

  * `:id` - **optional** - `String.t() | nil`

  * `:name` - **optional** - `String.t() | nil`

  * `:namespace` - **optional** - `String.t() | nil`

  * `:output` - **required** - `String.t() | list( ExOpenAI.Components.BetaInputTextContentParam.t() | ExOpenAI.Components.BetaInputImageContentParamAutoParam.t() | ExOpenAI.Components.BetaInputFileContentParam.t() )`
    Text, image, or file output of the function tool call.

  * `:status` - **optional** - `ExOpenAI.Components.BetaFunctionCallItemStatus.t() | nil`

  * `:type` - **required** - `:function_call_output`
    The type of the function tool call output. Always `function_call_output`.
    Allowed values: `"function_call_output"`
    Default: `"function_call_output"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: (ExOpenAI.Components.Beta_AgentTagParam.t() | nil) | nil,
          call_id: (String.t() | nil) | nil,
          caller: (ExOpenAI.Components.BetaToolCallCallerParam.t() | nil) | nil,
          id: (String.t() | nil) | nil,
          name: (String.t() | nil) | nil,
          namespace: (String.t() | nil) | nil,
          output:
            String.t()
            | list(
                (ExOpenAI.Components.BetaInputTextContentParam.t()
                 | ExOpenAI.Components.BetaInputImageContentParamAutoParam.t())
                | ExOpenAI.Components.BetaInputFileContentParam.t()
              ),
          status: (ExOpenAI.Components.BetaFunctionCallItemStatus.t() | nil) | nil,
          type: :function_call_output
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.Beta_AgentTagParam.input() | nil,
              optional(:call_id) => String.t() | nil,
              optional(:caller) => ExOpenAI.Components.BetaToolCallCallerParam.input() | nil,
              optional(:id) => String.t() | nil,
              optional(:name) => String.t() | nil,
              optional(:namespace) => String.t() | nil,
              required(:output) =>
                String.t()
                | list(
                    (ExOpenAI.Components.BetaInputTextContentParam.input()
                     | ExOpenAI.Components.BetaInputImageContentParamAutoParam.input())
                    | ExOpenAI.Components.BetaInputFileContentParam.input()
                  ),
              optional(:status) => ExOpenAI.Components.BetaFunctionCallItemStatus.input() | nil,
              required(:type) => :function_call_output | String.t()
            }
  defstruct [:agent, :call_id, :caller, :id, :name, :namespace, :output, :status, :type]
end
