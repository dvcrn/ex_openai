defmodule ExOpenAI.Components.EnvironmentParamSelfHosted do
  use ExOpenAI.Jason

  @moduledoc """
  An application-hosted environment configured inline.

  ## Fields

  * `:capability_directories` - **optional** - `list(String.t()) | nil`
    Directories that contain capabilities exposed to the agent. Defaults to an empty list.
    Constraints: minItems: 0, maxItems: 16384

  * `:type` - **required** - `:self_hosted`
    The type of the object. Always `self_hosted`.
    Allowed values: `"self_hosted"`
    Default: `"self_hosted"`

  * `:workspace_directory` - **required** - `String.t()`
    Absolute project directory inside the self-hosted environment.
    Constraints: minLength: 0, maxLength: 1048576
  """
  @type t() :: %{
          __struct__: __MODULE__,
          capability_directories: list(String.t()) | nil,
          type: :self_hosted,
          workspace_directory: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:capability_directories) => list(String.t()) | nil,
              required(:type) => :self_hosted | String.t(),
              required(:workspace_directory) => String.t()
            }
  defstruct [:capability_directories, :type, :workspace_directory]
end
