defmodule ExOpenAI.Components.ErrorBodyResource do
  use ExOpenAI.Jason

  @moduledoc """
  Details about an API error.

  ## Fields

  * `:code` - **required** - `String.t()`
    A machine-readable error code.
    Constraints: minLength: 0

  * `:message` - **required** - `String.t()`
    A human-readable error message.
    Constraints: minLength: 0

  * `:param` - **required** - `String.t() | nil`
    The request parameter that caused the error, or null for a request-wide error.
    Constraints: minLength: 0

  * `:type` - **required** - `String.t()`
    The error type.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          code: String.t(),
          message: String.t(),
          param: String.t() | nil,
          type: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:code) => String.t(),
              required(:message) => String.t(),
              required(:param) => String.t() | nil,
              required(:type) => String.t()
            }
  defstruct [:code, :message, :param, :type]
end
