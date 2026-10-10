defmodule ExOpenAI.Components.SessionEnvironmentErrorResource do
  use ExOpenAI.Jason

  @moduledoc """
  An error reported while preparing a session environment.

  ## Fields

  * `:code` - **required** - `String.t()`
    A machine-readable error code.
    Constraints: minLength: 0

  * `:message` - **required** - `String.t()`
    A human-readable error message.
    Constraints: minLength: 0

  * `:type` - **required** - `String.t()`
    The error type.
    Constraints: minLength: 0
  """
  @type t() :: %{__struct__: __MODULE__, code: String.t(), message: String.t(), type: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:code) => String.t(),
              required(:message) => String.t(),
              required(:type) => String.t()
            }
  defstruct [:code, :message, :type]
end
