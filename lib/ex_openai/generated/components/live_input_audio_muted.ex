defmodule ExOpenAI.Components.LiveInputAudioMuted do
  use ExOpenAI.Jason

  @moduledoc """
  Returned when a session.input_audio.mute command is accepted. Input audio is no longer sent to the model; sideband audio reflection continues.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:type` - **required** - `:"session.input_audio.muted"`
    The event type, always `session.input_audio.muted`.
    Allowed values: `"session.input_audio.muted"`
    Default: `"session.input_audio.muted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          event_id: String.t(),
          type: :"session.input_audio.muted"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:event_id) => String.t(),
              required(:type) => :"session.input_audio.muted" | String.t()
            }
  defstruct [:client_event_id, :event_id, :type]
end
