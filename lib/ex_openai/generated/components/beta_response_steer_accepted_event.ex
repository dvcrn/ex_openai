defmodule ExOpenAI.Components.BetaResponseSteerAcceptedEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when steering input has been validated and queued. Acceptance means
  the server owns the input, not that it has been applied. The successor's
  `response.created` event is the commit point. If accepted input cannot be
  committed, `response.steer.failed` returns it with the same steering ID.

  When the response stops for client-owned tool output or approval, the input
  remains queued and `response.steer.pending` is emitted after
  `response.completed`. Fill the pending event's `required_input` stubs with
  saved results and send one matching explicit `response.create` per parent.
  Do not resend accepted input while it is still queued.


  ## Fields

  * `:sequence_number` - **required** - `integer()`
    The sequence number for this event.

  * `:steer` - **required** - `%{required(:id) => String.t(), required(:previous_response_id) => String.t()}`
    The accepted steering submission.

  * `:stream_id` - **optional** - `String.t()`
    The WebSocket lane that emitted this event. This field is present when
  the target response's `response.create` event supplied a `stream_id`.

  * `:type` - **required** - `:"response.steer.accepted"`
    The event discriminator. Always `response.steer.accepted`.
    Allowed values: `"response.steer.accepted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          sequence_number: integer(),
          steer: %{required(:id) => String.t(), required(:previous_response_id) => String.t()},
          stream_id: String.t() | nil,
          type: :"response.steer.accepted"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:sequence_number) => integer(),
              required(:steer) => %{
                required(:id) => String.t(),
                required(:previous_response_id) => String.t()
              },
              optional(:stream_id) => String.t(),
              required(:type) => :"response.steer.accepted" | String.t()
            }
  defstruct [:sequence_number, :steer, :stream_id, :type]
end
