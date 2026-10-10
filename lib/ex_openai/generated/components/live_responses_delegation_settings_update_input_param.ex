defmodule ExOpenAI.Components.LiveResponsesDelegationSettingsUpdateInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  Updates to the Responses backend of an existing Live session. Omitted settings retain their current values.

  ## Fields

  * `:instructions` - **optional** - `String.t() | nil`

  * `:max_output_tokens` - **optional** - `integer() | nil`

  * `:model` - **optional** - `String.t()`
    The Responses backend model to use for subsequent delegated requests. Omit to keep the current backend model.

  * `:parallel_tool_calls` - **optional** - `boolean() | nil`

  * `:reasoning` - **optional** - `ExOpenAI.Components.LiveDelegationReasoningInputParam.t() | nil`

  * `:service_tier` - **optional** - `ExOpenAI.Components.LiveResponsesServiceTier.t() | nil`

  * `:text` - **optional** - `ExOpenAI.Components.LiveDelegationTextInputParam.t() | nil`

  * `:tool_choice` - **optional** - `ExOpenAI.Components.LiveToolChoiceEnum.t() | ExOpenAI.Components.LiveFunctionToolChoiceParam.t() | ExOpenAI.Components.LiveMCPToolChoiceParam.t() | ExOpenAI.Components.LiveSpecificFileSearchParam.t() | ExOpenAI.Components.LiveSpecificWebSearchParam.t() | ExOpenAI.Components.LiveSpecificWebSearchPreviewParam.t() | ExOpenAI.Components.LiveSpecificImageGenParam.t() | ExOpenAI.Components.LiveSpecificComputerParam.t() | ExOpenAI.Components.LiveSpecificCodeInterpreterParam.t() | ExOpenAI.Components.LiveSpecificProgrammaticToolCallingParam.t() | ExOpenAI.Components.LiveSpecificFunctionShellParam.t() | ExOpenAI.Components.LiveSpecificCustomToolParam.t() | ExOpenAI.Components.LiveSpecificApplyPatchParam.t() | ExOpenAI.Components.LiveAllowedToolsChoiceParam.t()`
    Controls which tool the Responses backend uses when handling a task delegated by the Live model.

  * `:tools` - **optional** - `list( ExOpenAI.Components.LiveFunctionToolInputParam.t() | ExOpenAI.Components.LiveWebSearchToolInputParam.t() | ExOpenAI.Components.LiveFileSearchToolInputParam.t() | ExOpenAI.Components.LiveCodeInterpreterToolInputParam.t() | ExOpenAI.Components.LiveHostedShellToolInputParam.t() | ExOpenAI.Components.LiveImageGenerationToolInputParam.t() | ExOpenAI.Components.LiveMCPToolInputParam.t() | ExOpenAI.Components.LiveCustomToolInputParam.t() | ExOpenAI.Components.LiveNamespaceToolInputParam.t() | ExOpenAI.Components.LiveToolSearchToolInputParam.t() | ExOpenAI.Components.LiveProgrammaticToolInputParam.t() | ExOpenAI.Components.LiveComputerToolInputParam.t() | ExOpenAI.Components.LiveApplyPatchToolInputParam.t() )`
    Tools available to the Responses backend while it handles tasks delegated by the Live model.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          instructions: (String.t() | nil) | nil,
          max_output_tokens: (integer() | nil) | nil,
          model: String.t() | nil,
          parallel_tool_calls: (boolean() | nil) | nil,
          reasoning: (ExOpenAI.Components.LiveDelegationReasoningInputParam.t() | nil) | nil,
          service_tier: (ExOpenAI.Components.LiveResponsesServiceTier.t() | nil) | nil,
          text: (ExOpenAI.Components.LiveDelegationTextInputParam.t() | nil) | nil,
          tool_choice:
            ((ExOpenAI.Components.LiveToolChoiceEnum.t()
              | ((((((((((ExOpenAI.Components.LiveFunctionToolChoiceParam.t()
                          | ExOpenAI.Components.LiveMCPToolChoiceParam.t())
                         | ExOpenAI.Components.LiveSpecificFileSearchParam.t())
                        | ExOpenAI.Components.LiveSpecificWebSearchParam.t())
                       | ExOpenAI.Components.LiveSpecificWebSearchPreviewParam.t())
                      | ExOpenAI.Components.LiveSpecificImageGenParam.t())
                     | ExOpenAI.Components.LiveSpecificComputerParam.t())
                    | ExOpenAI.Components.LiveSpecificCodeInterpreterParam.t())
                   | ExOpenAI.Components.LiveSpecificProgrammaticToolCallingParam.t())
                  | ExOpenAI.Components.LiveSpecificFunctionShellParam.t())
                 | ExOpenAI.Components.LiveSpecificCustomToolParam.t())
              | ExOpenAI.Components.LiveSpecificApplyPatchParam.t())
             | ExOpenAI.Components.LiveAllowedToolsChoiceParam.t())
            | nil,
          tools:
            list(
              (((((((((((ExOpenAI.Components.LiveFunctionToolInputParam.t()
                         | ExOpenAI.Components.LiveWebSearchToolInputParam.t())
                        | ExOpenAI.Components.LiveFileSearchToolInputParam.t())
                       | ExOpenAI.Components.LiveCodeInterpreterToolInputParam.t())
                      | ExOpenAI.Components.LiveHostedShellToolInputParam.t())
                     | ExOpenAI.Components.LiveImageGenerationToolInputParam.t())
                    | ExOpenAI.Components.LiveMCPToolInputParam.t())
                   | ExOpenAI.Components.LiveCustomToolInputParam.t())
                  | ExOpenAI.Components.LiveNamespaceToolInputParam.t())
                 | ExOpenAI.Components.LiveToolSearchToolInputParam.t())
                | ExOpenAI.Components.LiveProgrammaticToolInputParam.t())
               | ExOpenAI.Components.LiveComputerToolInputParam.t())
              | ExOpenAI.Components.LiveApplyPatchToolInputParam.t()
            )
            | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:instructions) => String.t() | nil,
              optional(:max_output_tokens) => integer() | nil,
              optional(:model) => String.t(),
              optional(:parallel_tool_calls) => boolean() | nil,
              optional(:reasoning) =>
                ExOpenAI.Components.LiveDelegationReasoningInputParam.input() | nil,
              optional(:service_tier) =>
                ExOpenAI.Components.LiveResponsesServiceTier.input() | nil,
              optional(:text) => ExOpenAI.Components.LiveDelegationTextInputParam.input() | nil,
              optional(:tool_choice) =>
                (ExOpenAI.Components.LiveToolChoiceEnum.input()
                 | ((((((((((ExOpenAI.Components.LiveFunctionToolChoiceParam.input()
                             | ExOpenAI.Components.LiveMCPToolChoiceParam.input())
                            | ExOpenAI.Components.LiveSpecificFileSearchParam.input())
                           | ExOpenAI.Components.LiveSpecificWebSearchParam.input())
                          | ExOpenAI.Components.LiveSpecificWebSearchPreviewParam.input())
                         | ExOpenAI.Components.LiveSpecificImageGenParam.input())
                        | ExOpenAI.Components.LiveSpecificComputerParam.input())
                       | ExOpenAI.Components.LiveSpecificCodeInterpreterParam.input())
                      | ExOpenAI.Components.LiveSpecificProgrammaticToolCallingParam.input())
                     | ExOpenAI.Components.LiveSpecificFunctionShellParam.input())
                    | ExOpenAI.Components.LiveSpecificCustomToolParam.input())
                 | ExOpenAI.Components.LiveSpecificApplyPatchParam.input())
                | ExOpenAI.Components.LiveAllowedToolsChoiceParam.input(),
              optional(:tools) =>
                list(
                  (((((((((((ExOpenAI.Components.LiveFunctionToolInputParam.input()
                             | ExOpenAI.Components.LiveWebSearchToolInputParam.input())
                            | ExOpenAI.Components.LiveFileSearchToolInputParam.input())
                           | ExOpenAI.Components.LiveCodeInterpreterToolInputParam.input())
                          | ExOpenAI.Components.LiveHostedShellToolInputParam.input())
                         | ExOpenAI.Components.LiveImageGenerationToolInputParam.input())
                        | ExOpenAI.Components.LiveMCPToolInputParam.input())
                       | ExOpenAI.Components.LiveCustomToolInputParam.input())
                      | ExOpenAI.Components.LiveNamespaceToolInputParam.input())
                     | ExOpenAI.Components.LiveToolSearchToolInputParam.input())
                    | ExOpenAI.Components.LiveProgrammaticToolInputParam.input())
                   | ExOpenAI.Components.LiveComputerToolInputParam.input())
                  | ExOpenAI.Components.LiveApplyPatchToolInputParam.input()
                )
            }
  defstruct [
    :instructions,
    :max_output_tokens,
    :model,
    :parallel_tool_calls,
    :reasoning,
    :service_tier,
    :text,
    :tool_choice,
    :tools
  ]
end
