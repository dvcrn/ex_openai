defmodule ExOpenAI.Components.LiveTransportCallError do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveTransportCallError.

  ## Fields

  * `:code` - **required** - `String.t()`
    The call setup failure code.

  * `:message` - **required** - `String.t()`

  * `:param` - **optional** - `String.t()`
    The parameter related to the error, if any. Empty when no parameter applies.

  * `:type` - **required** - `:call_error`
    Allowed values: `"call_error"`
    Default: `"call_error"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          code: String.t(),
          message: String.t(),
          param: String.t() | nil,
          type: :call_error
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:code) => String.t(),
              required(:message) => String.t(),
              optional(:param) => String.t(),
              required(:type) => :call_error | String.t()
            }
  defstruct [:code, :message, :param, :type]
end
