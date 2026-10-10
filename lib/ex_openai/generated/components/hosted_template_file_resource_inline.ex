defmodule ExOpenAI.Components.HostedTemplateFileResourceInline do
  use ExOpenAI.Jason

  @moduledoc """
  Metadata for confidential inline file contents.

  ## Fields

  * `:path` - **required** - `String.t()`
    The file's absolute path inside the environment.
    Constraints: minLength: 0

  * `:size_bytes` - **required** - `integer()`
    The decoded size of the inline file in bytes.
    Format: `int64`
    Constraints: minimum: 0

  * `:type` - **required** - `:inline`
    The type of the object. Always `inline`.
    Allowed values: `"inline"`
    Default: `"inline"`
  """
  @type t() :: %{__struct__: __MODULE__, path: String.t(), size_bytes: integer(), type: :inline}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:path) => String.t(),
              required(:size_bytes) => integer(),
              required(:type) => :inline | String.t()
            }
  defstruct [:path, :size_bytes, :type]
end
