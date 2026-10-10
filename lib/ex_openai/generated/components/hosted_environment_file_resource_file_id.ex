defmodule ExOpenAI.Components.HostedEnvironmentFileResourceFileId do
  use ExOpenAI.Jason

  @moduledoc """
  A file copied from the OpenAI Files API.

  ## Fields

  * `:file_id` - **required** - `String.t()`
    The ID of the uploaded file.
    Constraints: minLength: 0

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

  * `:type` - **required** - `:file_id`
    The type of the object. Always `file_id`.
    Allowed values: `"file_id"`
    Default: `"file_id"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          file_id: String.t(),
          id: String.t(),
          path: String.t(),
          size_bytes: integer(),
          type: :file_id
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:file_id) => String.t(),
              required(:id) => String.t(),
              required(:path) => String.t(),
              required(:size_bytes) => integer(),
              required(:type) => :file_id | String.t()
            }
  defstruct [:file_id, :id, :path, :size_bytes, :type]
end
