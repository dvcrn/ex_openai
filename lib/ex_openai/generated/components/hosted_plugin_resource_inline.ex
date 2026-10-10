defmodule ExOpenAI.Components.HostedPluginResourceInline do
  use ExOpenAI.Jason

  @moduledoc """
  A plugin installed from an inline ZIP archive.

  ## Fields

  * `:description` - **required** - `String.t()`
    The installed plugin description.
    Constraints: minLength: 0

  * `:name` - **required** - `String.t()`
    The installed plugin name.
    Constraints: minLength: 0

  * `:type` - **required** - `:inline`
    The type of the object. Always `inline`.
    Allowed values: `"inline"`
    Default: `"inline"`
  """
  @type t() :: %{__struct__: __MODULE__, description: String.t(), name: String.t(), type: :inline}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:description) => String.t(),
              required(:name) => String.t(),
              required(:type) => :inline | String.t()
            }
  defstruct [:description, :name, :type]
end
