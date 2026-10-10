defmodule ExOpenAI.Components.BetaResponseSteerEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Queues user input to steer a response on this WebSocket connection. Input
  can contain text, images, and files. Steering is supported only for
  single-agent responses on models and execution modes that support steering.
  Responses bound to a conversation or using automatic compaction do not
  support steering.

  A `response.steer.accepted` event acknowledges that the server owns the
  queued input, not that it has been applied. The successor's `response.created`
  event is the commit point. Input that cannot be committed is returned in
  `response.steer.failed`.

  Steering may cause the active response to finish at a safe output boundary
  with `response.incomplete` and `incomplete_details.reason` set to `steered`,
  followed automatically by a successor `response.created`. Normal completion
  can also be followed by an automatic successor. Automatic successors inherit
  the previous response's settings and continue from it with the queued input.

  If the response stops for client-owned tool output or approval, accepted
  steering input remains queued and `response.steer.pending` is emitted after
  `response.completed`. Fill the `required_input` stubs from that event with
  saved tool results or approval decisions, and send one explicit
  `response.create` per parent with the same `previous_response_id` and
  WebSocket lane. Do not rerun tools or resend accepted steering input. The
  queued input is prepended in submission order to that request's input, and
  the explicit request retains its own settings.

  This event accepts only `type`, `previous_response_id`, and `input`. Do not
  send `stream_id`; the target response determines the WebSocket lane.


  ## Fields

  * `:input` - **required** - `ExOpenAI.Components.BetaResponseSteerInput.t()`

  * `:previous_response_id` - **required** - `String.t()`
    The ID of the response to steer on this WebSocket connection.

  * `:type` - **required** - `:"response.steer"`
    The event discriminator. Always `response.steer`.
    Allowed values: `"response.steer"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          input: ExOpenAI.Components.BetaResponseSteerInput.t(),
          previous_response_id: String.t(),
          type: :"response.steer"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:input) => ExOpenAI.Components.BetaResponseSteerInput.input(),
              required(:previous_response_id) => String.t(),
              required(:type) => :"response.steer" | String.t()
            }
  defstruct [:input, :previous_response_id, :type]
end
