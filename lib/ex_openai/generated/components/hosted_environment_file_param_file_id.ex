defmodule ExOpenAI.Components.HostedEnvironmentFileParamFileId do
  use ExOpenAI.Jason

  @moduledoc """
  A file previously uploaded through the OpenAI Files API.

  ## Fields

  * `:file_id` - **required** - `String.t()`
    The ID of the uploaded file.
    Constraints: minLength: 1, maxLength: 256

  * `:path` - **required** - `String.t()`
    The absolute destination path inside `/workspace`.
    Constraints: minLength: 1, maxLength: 4096

  * `:type` - **required** - `:file_id`
    The type of the object. Always `file_id`.
    Allowed values: `"file_id"`
    Default: `"file_id"`
  """
  @type t() :: %{__struct__: __MODULE__, file_id: String.t(), path: String.t(), type: :file_id}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:file_id) => String.t(),
              required(:path) => String.t(),
              required(:type) => :file_id | String.t()
            }
  defstruct [:file_id, :path, :type]
end
