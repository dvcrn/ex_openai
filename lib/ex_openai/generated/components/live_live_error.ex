defmodule ExOpenAI.Components.LiveLiveError do
  use ExOpenAI.Jason

  @moduledoc """
  Details of an error encountered by the Live session, including the affected parameter or client command when available.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command that caused the error, when supplied.

  * `:code` - **required** - `String.t()`
    A machine-readable code identifying the Live error, such as `unknown_parameter`.

  * `:message` - **required** - `String.t()`
    A human-readable explanation of the Live error.

  * `:param` - **optional** - `String.t()`
    The parameter that caused the error, when applicable, such as `session.voice`.

  * `:type` - **required** - `String.t()`
    The category of error, such as `invalid_request_error` for an invalid Live client command.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          code: String.t(),
          message: String.t(),
          param: String.t() | nil,
          type: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:code) => String.t(),
              required(:message) => String.t(),
              optional(:param) => String.t(),
              required(:type) => String.t()
            }
  defstruct [:client_event_id, :code, :message, :param, :type]
end
