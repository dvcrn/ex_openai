defmodule ExOpenAI.Components.ResponseWsError do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when an error occurs while processing a Responses WebSocket request.

  ## Fields

  * `:error` - **required** - `ExOpenAI.Components.ErrorPayload.t()`
    Details about the error.

  * `:sequence_number` - **optional** - `integer()`
    The sequence number of an error emitted by the response stream.

  * `:status` - **optional** - `integer()`
    The HTTP status code associated with a WebSocket protocol error.

  * `:stream_id` - **optional** - `String.t()`
    The WebSocket lane that emitted this event. This field is present when the
  originating `response.create` event supplied a `stream_id`.

  * `:type` - **required** - `:error`
    The type of the event. Always `error`.
    Allowed values: `"error"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          error: ExOpenAI.Components.ErrorPayload.t(),
          sequence_number: integer() | nil,
          status: integer() | nil,
          stream_id: String.t() | nil,
          type: :error
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:error) => ExOpenAI.Components.ErrorPayload.input(),
              optional(:sequence_number) => integer(),
              optional(:status) => integer(),
              optional(:stream_id) => String.t(),
              required(:type) => :error | String.t()
            }
  defstruct [:error, :sequence_number, :status, :stream_id, :type]
end
