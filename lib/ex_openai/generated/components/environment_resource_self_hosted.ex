defmodule ExOpenAI.Components.EnvironmentResourceSelfHosted do
  use ExOpenAI.Jason

  @moduledoc """
  An environment hosted by the application.

  ## Fields

  * `:capability_directories` - **required** - `list(String.t())`
    Directories that contain capabilities exposed to the agent.
    Constraints: minItems: 0, maxItems: 2000

  * `:id` - **required** - `String.t()`
    The public ID of the environment.
    Constraints: minLength: 0

  * `:remote_url` - **required** - `String.t()`
    Pass this URL unchanged to `codex exec-server --remote` when connecting this environment.
    Constraints: minLength: 0

  * `:type` - **required** - `:self_hosted`
    The type of the object. Always `self_hosted`.
    Allowed values: `"self_hosted"`
    Default: `"self_hosted"`

  * `:workspace_directory` - **required** - `String.t()`
    The absolute project directory inside the environment. Defaults to `/workspace`.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          capability_directories: list(String.t()),
          id: String.t(),
          remote_url: String.t(),
          type: :self_hosted,
          workspace_directory: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:capability_directories) => list(String.t()),
              required(:id) => String.t(),
              required(:remote_url) => String.t(),
              required(:type) => :self_hosted | String.t(),
              required(:workspace_directory) => String.t()
            }
  defstruct [:capability_directories, :id, :remote_url, :type, :workspace_directory]
end
