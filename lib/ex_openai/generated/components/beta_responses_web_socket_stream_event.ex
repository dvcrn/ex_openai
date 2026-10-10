defmodule ExOpenAI.Components.BetaResponsesWebSocketStreamEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaResponsesWebSocketStreamEvent.

  ## Fields

  * `:stream_id` - **optional** - `String.t()`
    The WebSocket lane that emitted this event. This field is present
  when the originating `response.create` event supplied a
  `stream_id`.
  """
  @type t() :: %{__struct__: __MODULE__, stream_id: String.t() | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{optional(:stream_id) => String.t()}
  defstruct [:stream_id]
end
