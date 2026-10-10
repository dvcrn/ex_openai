defmodule ExOpenAI.Components.SessionErrorResource do
  use ExOpenAI.Jason

  @moduledoc """
  An error payload with the same public fields as Responses API streaming errors.

  ## Fields

  * `:code` - **required** - `String.t() | nil`
    The machine-readable error code, if any.
    Constraints: minLength: 0

  * `:message` - **required** - `String.t()`
    A customer-safe explanation of the error.
    Constraints: minLength: 0

  * `:param` - **required** - `String.t() | nil`
    The request parameter associated with the error, if any.
    Constraints: minLength: 0

  * `:type` - **required** - `String.t()`
    The error type.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          code: String.t() | nil,
          message: String.t(),
          param: String.t() | nil,
          type: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:code) => String.t() | nil,
              required(:message) => String.t(),
              required(:param) => String.t() | nil,
              required(:type) => String.t()
            }
  defstruct [:code, :message, :param, :type]
end
