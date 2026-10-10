defmodule ExOpenAI.Components.SessionRequiredActionResourceEnvironmentConnection do
  use ExOpenAI.Jason

  @moduledoc """
  Reconnect a session environment.

  ## Fields

  * `:environment_id` - **required** - `String.t()`
    The ID of the environment to reconnect.
    Constraints: minLength: 0

  * `:type` - **required** - `:environment_connection`
    The type of the object. Always `environment_connection`.
    Allowed values: `"environment_connection"`
    Default: `"environment_connection"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          environment_id: String.t(),
          type: :environment_connection
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:environment_id) => String.t(),
              required(:type) => :environment_connection | String.t()
            }
  defstruct [:environment_id, :type]
end
