defmodule ExOpenAI.Components.SessionEnvironmentStateResource do
  use ExOpenAI.Jason

  @moduledoc """
  The current state of a session environment.

  ## Fields

  * `:error` - **required** - `ExOpenAI.Components.SessionEnvironmentErrorResource.t() | nil`
    The error reported while preparing the environment, if any.

  * `:id` - **required** - `String.t()`
    The public ID of the environment.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.SessionEnvironmentStatusResource.t()`
    The environment's connection status.

  * `:type` - **required** - `String.t()`
    The environment type.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          error: ExOpenAI.Components.SessionEnvironmentErrorResource.t() | nil,
          id: String.t(),
          status: ExOpenAI.Components.SessionEnvironmentStatusResource.t(),
          type: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:error) =>
                ExOpenAI.Components.SessionEnvironmentErrorResource.input() | nil,
              required(:id) => String.t(),
              required(:status) => ExOpenAI.Components.SessionEnvironmentStatusResource.input(),
              required(:type) => String.t()
            }
  defstruct [:error, :id, :status, :type]
end
