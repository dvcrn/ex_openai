defmodule ExOpenAI.Components.BetaResponseWsError do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when an error occurs while processing a Responses WebSocket request.

  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.BetaAgentTag.t() | nil`
    The agent that owns this multi-agent streaming event.

  * `:error` - **required** - `ExOpenAI.Components.BetaErrorPayload.t()`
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
          agent: (ExOpenAI.Components.BetaAgentTag.t() | nil) | nil,
          error: ExOpenAI.Components.BetaErrorPayload.t(),
          sequence_number: integer() | nil,
          status: integer() | nil,
          stream_id: String.t() | nil,
          type: :error
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
              required(:error) => ExOpenAI.Components.BetaErrorPayload.input(),
              optional(:sequence_number) => integer(),
              optional(:status) => integer(),
              optional(:stream_id) => String.t(),
              required(:type) => :error | String.t()
            }
  defstruct [:agent, :error, :sequence_number, :status, :stream_id, :type]
end
