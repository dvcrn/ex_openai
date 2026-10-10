defmodule ExOpenAI.Components.HostedEnvironmentFileResourceInline do
  use ExOpenAI.Jason

  @moduledoc """
  A file supplied inline when the session was created.

  ## Fields

  * `:id` - **required** - `String.t()`
    The session-scoped ID of the file in the execution environment.
    Constraints: minLength: 0

  * `:path` - **required** - `String.t()`
    The file's absolute path inside the environment.
    Constraints: minLength: 0

  * `:size_bytes` - **required** - `integer()`
    The decoded file size in bytes.
    Format: `int64`
    Constraints: minimum: 0

  * `:type` - **required** - `:inline`
    The type of the object. Always `inline`.
    Allowed values: `"inline"`
    Default: `"inline"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          id: String.t(),
          path: String.t(),
          size_bytes: integer(),
          type: :inline
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:id) => String.t(),
              required(:path) => String.t(),
              required(:size_bytes) => integer(),
              required(:type) => :inline | String.t()
            }
  defstruct [:id, :path, :size_bytes, :type]
end
