defmodule ExOpenAI.Components.LiveInputAudioUnmuted do
  use ExOpenAI.Jason

  @moduledoc """
  Returned when a session.input_audio.unmute command is accepted. Input audio is sent to the model again.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:type` - **required** - `:"session.input_audio.unmuted"`
    The event type, always `session.input_audio.unmuted`.
    Allowed values: `"session.input_audio.unmuted"`
    Default: `"session.input_audio.unmuted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          event_id: String.t(),
          type: :"session.input_audio.unmuted"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:event_id) => String.t(),
              required(:type) => :"session.input_audio.unmuted" | String.t()
            }
  defstruct [:client_event_id, :event_id, :type]
end
