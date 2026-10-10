defmodule ExOpenAI.Components.LiveAllowedServerEventParam do
  use ExOpenAI.Jason

  @moduledoc """
  A Live server event selector for the WebRTC frontend data channel.

  ## Fields

  * `:response_event` - **optional** - `String.t()`
    The nested Responses event type. Required when type is 'response.event'; forbidden for other event types.
    Constraints: minLength: 1, maxLength: 256

  * `:type` - **required** - `String.t()`
    The outer Live server event type. Use 'response.event' for Responses events.
    Constraints: minLength: 1, maxLength: 256
  """
  @type t() :: %{__struct__: __MODULE__, response_event: String.t() | nil, type: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{optional(:response_event) => String.t(), required(:type) => String.t()}
  defstruct [:response_event, :type]
end
