defmodule ExOpenAI.Components.LiveAllowedToolsChoiceParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveAllowedToolsChoiceParam.

  ## Fields

  * `:mode` - **optional** - `ExOpenAI.Components.LiveToolChoiceValueEnum.t() | nil`

  * `:tools` - **required** - `list( ExOpenAI.Components.LiveFunctionToolChoiceParam.t() | ExOpenAI.Components.LiveMCPToolChoiceParam.t() | ExOpenAI.Components.LiveSpecificFileSearchParam.t() | ExOpenAI.Components.LiveSpecificWebSearchParam.t() | ExOpenAI.Components.LiveSpecificWebSearchPreviewParam.t() | ExOpenAI.Components.LiveSpecificImageGenParam.t() | ExOpenAI.Components.LiveSpecificComputerParam.t() | ExOpenAI.Components.LiveSpecificCodeInterpreterParam.t() | ExOpenAI.Components.LiveSpecificProgrammaticToolCallingParam.t() | ExOpenAI.Components.LiveSpecificFunctionShellParam.t() | ExOpenAI.Components.LiveSpecificCustomToolParam.t() | ExOpenAI.Components.LiveSpecificApplyPatchParam.t() )`
    The tools that the delegated Responses model may call.
    Constraints: minItems: 1, maxItems: 128

  * `:type` - **required** - `:allowed_tools`
    The tool choice type. Always `allowed_tools`.
    Allowed values: `"allowed_tools"`
    Default: `"allowed_tools"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          mode: (ExOpenAI.Components.LiveToolChoiceValueEnum.t() | nil) | nil,
          tools:
            list(
              ((((((((((ExOpenAI.Components.LiveFunctionToolChoiceParam.t()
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
              | ExOpenAI.Components.LiveSpecificApplyPatchParam.t()
            ),
          type: :allowed_tools
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:mode) => ExOpenAI.Components.LiveToolChoiceValueEnum.input() | nil,
              required(:tools) =>
                list(
                  ((((((((((ExOpenAI.Components.LiveFunctionToolChoiceParam.input()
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
                  | ExOpenAI.Components.LiveSpecificApplyPatchParam.input()
                ),
              required(:type) => :allowed_tools | String.t()
            }
  defstruct [:mode, :tools, :type]
end
