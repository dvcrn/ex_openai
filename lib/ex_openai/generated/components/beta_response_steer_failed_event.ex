defmodule ExOpenAI.Components.BetaResponseSteerFailedEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when steering input is rejected or cannot be committed to a
  successor response. Returns the original, uncommitted input so the client
  can carry it into `response.create` when appropriate. Invalid input must
  be corrected before retrying.

  Failures after acceptance include the same steering ID. Failures before an
  ID is allocated omit `steer.id`. A lost connection or missing acknowledgement
  leaves the outcome unknown; it is not proof that the input was rejected.


  ## Fields

  * `:error` - **required** - `%{ required(:code) => ExOpenAI.Components.BetaResponseSteerErrorCode.t(), required(:message) => String.t(), required(:type) => :invalid_request_error }`
    Information about why the input could not be committed.

  * `:sequence_number` - **required** - `integer()`
    The sequence number for this event.

  * `:steer` - **required** - `%{ optional(:id) => String.t(), required(:input) => ExOpenAI.Components.BetaResponseSteerInput.t(), required(:previous_response_id) => String.t() }`
    The steering submission that could not be committed.

  * `:stream_id` - **optional** - `String.t()`
    The WebSocket lane that emitted this event, when the target response is
  available and its `response.create` event supplied a `stream_id`.

  * `:type` - **required** - `:"response.steer.failed"`
    The event discriminator. Always `response.steer.failed`.
    Allowed values: `"response.steer.failed"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          error: %{
            required(:code) => ExOpenAI.Components.BetaResponseSteerErrorCode.t(),
            required(:message) => String.t(),
            required(:type) => :invalid_request_error
          },
          sequence_number: integer(),
          steer: %{
            optional(:id) => String.t(),
            required(:input) => ExOpenAI.Components.BetaResponseSteerInput.t(),
            required(:previous_response_id) => String.t()
          },
          stream_id: String.t() | nil,
          type: :"response.steer.failed"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:error) => %{
                required(:code) => ExOpenAI.Components.BetaResponseSteerErrorCode.input(),
                required(:message) => String.t(),
                required(:type) => :invalid_request_error | String.t()
              },
              required(:sequence_number) => integer(),
              required(:steer) => %{
                optional(:id) => String.t(),
                required(:input) => ExOpenAI.Components.BetaResponseSteerInput.input(),
                required(:previous_response_id) => String.t()
              },
              optional(:stream_id) => String.t(),
              required(:type) => :"response.steer.failed" | String.t()
            }
  defstruct [:error, :sequence_number, :steer, :stream_id, :type]
end
