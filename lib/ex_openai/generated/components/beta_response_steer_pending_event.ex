defmodule ExOpenAI.Components.BetaResponseSteerPendingEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when accepted steering input remains queued after the target
  response completes. The server still owns the input. Do not resend it.
  The successor's `response.created` event is the commit point.

  When `reason` is `waiting_for_required_input`, this event follows
  `response.completed` while the response waits for the tool results or
  approval decisions identified by `required_input`. Copy those stubs, fill
  their result fields using the ordinary `response.create` input schemas,
  and submit one continuation per parent with the same `previous_response_id`
  and WebSocket lane. Use saved results without rerunning tools. The queued
  steering input is prepended in submission order to the continuation's
  input. That explicit request retains its own settings.

  This notification is emitted at most once per steering submission. Multiple
  submissions for the same parent can report the same required inputs; they
  do not each require a separate continuation.


  ## Fields

  * `:reason` - **required** - `ExOpenAI.Components.BetaResponseSteerPendingReason.t()`

  * `:required_input` - **required** - `list(ExOpenAI.Components.BetaResponseSteerRequiredInput.t())`
    Input stubs identifying outstanding client-owned tool results or
  approval decisions. Each stub contains identifying fields only; the
  client supplies the result before including it in `response.create`.
    Constraints: minItems: 1

  * `:sequence_number` - **required** - `integer()`
    The sequence number for this event.

  * `:steer` - **required** - `%{required(:id) => String.t(), required(:previous_response_id) => String.t()}`
    The steering submission that remains queued.

  * `:stream_id` - **optional** - `String.t()`
    The WebSocket lane that emitted this event. This field is present when
  the target response's `response.create` event supplied a `stream_id`.

  * `:type` - **required** - `:"response.steer.pending"`
    The event discriminator. Always `response.steer.pending`.
    Allowed values: `"response.steer.pending"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          reason: ExOpenAI.Components.BetaResponseSteerPendingReason.t(),
          required_input: list(ExOpenAI.Components.BetaResponseSteerRequiredInput.t()),
          sequence_number: integer(),
          steer: %{required(:id) => String.t(), required(:previous_response_id) => String.t()},
          stream_id: String.t() | nil,
          type: :"response.steer.pending"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:reason) => ExOpenAI.Components.BetaResponseSteerPendingReason.input(),
              required(:required_input) =>
                list(ExOpenAI.Components.BetaResponseSteerRequiredInput.input()),
              required(:sequence_number) => integer(),
              required(:steer) => %{
                required(:id) => String.t(),
                required(:previous_response_id) => String.t()
              },
              optional(:stream_id) => String.t(),
              required(:type) => :"response.steer.pending" | String.t()
            }
  defstruct [:reason, :required_input, :sequence_number, :steer, :stream_id, :type]
end
