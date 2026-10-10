defmodule ExOpenAI.Components.EnvironmentFileResource do
  use ExOpenAI.Jason

  @moduledoc """
  A live file in an execution environment.

  ## Fields

  * `:environment_id` - **required** - `String.t()`
    The ID of the environment containing this file.
    Constraints: minLength: 0

  * `:object` - **required** - `:"agent.environment.file"`
    The object type. Always `agent.environment.file`.
    Allowed values: `"agent.environment.file"`
    Default: `"agent.environment.file"`

  * `:path` - **required** - `String.t()`
    The absolute file path inside the environment's workspace.
    Constraints: minLength: 0

  * `:size_bytes` - **required** - `integer()`
    The file size in bytes.
    Format: `int64`
    Constraints: minimum: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          environment_id: String.t(),
          object: :"agent.environment.file",
          path: String.t(),
          size_bytes: integer()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:environment_id) => String.t(),
              required(:object) => :"agent.environment.file" | String.t(),
              required(:path) => String.t(),
              required(:size_bytes) => integer()
            }
  defstruct [:environment_id, :object, :path, :size_bytes]
end
