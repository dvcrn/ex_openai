defmodule ExOpenAI.Components.SessionTurnErrorResource do
  use ExOpenAI.Jason

  @moduledoc """
  A customer-safe error describing why a session request failed.

  ## Fields

  * `:code` - **required** - `ExOpenAI.Components.SessionTurnErrorCodeResource.t()`
    A stable, machine-readable failure category.

  * `:message` - **required** - `String.t()`
    A customer-safe explanation of the failure.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          code: ExOpenAI.Components.SessionTurnErrorCodeResource.t(),
          message: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:code) => ExOpenAI.Components.SessionTurnErrorCodeResource.input(),
              required(:message) => String.t()
            }
  defstruct [:code, :message]
end
