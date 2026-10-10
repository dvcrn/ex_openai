defmodule ExOpenAI.Components.HostedEnvironmentFileParamInline do
  use ExOpenAI.Jason

  @moduledoc """
  A file supplied directly as standard-base64 data.

  ## Fields

  * `:data` - **required** - `String.t()`
    The standard-base64-encoded file contents.
    Constraints: minLength: 0, maxLength: 6990508

  * `:path` - **required** - `String.t()`
    The absolute destination path inside `/workspace`.
    Constraints: minLength: 1, maxLength: 4096

  * `:type` - **required** - `:inline`
    The type of the object. Always `inline`.
    Allowed values: `"inline"`
    Default: `"inline"`
  """
  @type t() :: %{__struct__: __MODULE__, data: String.t(), path: String.t(), type: :inline}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:data) => String.t(),
              required(:path) => String.t(),
              required(:type) => :inline | String.t()
            }
  defstruct [:data, :path, :type]
end
