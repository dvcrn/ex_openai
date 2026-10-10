defmodule ExOpenAI.Components.ToolSearchOutputNamespaceToolParam do
  use ExOpenAI.Jason

  @moduledoc """
  Groups function/custom tools under a shared namespace.

  ## Fields

  * `:description` - **required** - `String.t()`
    A description of the namespace shown to the model.

  * `:name` - **required** - `String.t()`
    The namespace name used in tool calls (for example, `crm`).
    Constraints: minLength: 1

  * `:tools` - **required** - `list( ExOpenAI.Components.ToolSearchOutputFunctionToolParam.t() | ExOpenAI.Components.CustomToolParam.t() )`
    The function/custom tools loaded inside this namespace.
    Constraints: minItems: 1

  * `:type` - **required** - `:namespace`
    The type of the tool. Always `namespace`.
    Allowed values: `"namespace"`
    Default: `"namespace"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          description: String.t(),
          name: String.t(),
          tools:
            list(
              ExOpenAI.Components.ToolSearchOutputFunctionToolParam.t()
              | ExOpenAI.Components.CustomToolParam.t()
            ),
          type: :namespace
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:description) => String.t(),
              required(:name) => String.t(),
              required(:tools) =>
                list(
                  ExOpenAI.Components.ToolSearchOutputFunctionToolParam.input()
                  | ExOpenAI.Components.CustomToolParam.input()
                ),
              required(:type) => :namespace | String.t()
            }
  defstruct [:description, :name, :tools, :type]
end
