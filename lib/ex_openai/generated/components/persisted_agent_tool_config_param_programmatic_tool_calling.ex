defmodule ExOpenAI.Components.PersistedAgentToolConfigParamProgrammaticToolCalling do
  use ExOpenAI.Jason

  @moduledoc """
  Enables calling tools from model-generated code.

  ## Fields

  * `:enabled` - **optional** - `boolean()`
    Whether tools can be called from model-generated code. Defaults to `true`.
    Default: `true`

  * `:type` - **required** - `:programmatic_tool_calling`
    The type of the object. Always `programmatic_tool_calling`.
    Allowed values: `"programmatic_tool_calling"`
    Default: `"programmatic_tool_calling"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          enabled: boolean() | nil,
          type: :programmatic_tool_calling
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:enabled) => boolean(),
              required(:type) => :programmatic_tool_calling | String.t()
            }
  defstruct [:enabled, :type]
end
