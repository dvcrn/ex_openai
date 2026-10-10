defmodule ExOpenAI.Components.LiveInputAudioAppend do
  use ExOpenAI.Jason

  @moduledoc """
  Input audio received from the primary transport and reflected to a Live sideband connection before model-input muting.

  ## Fields

  * `:audio` - **required** - `String.t()`
    Base64-encoded raw mono PCM16LE at 24 kHz received from the primary transport, reflected to the sideband before model-input muting. This server event uses the same audio key as the client command, but is not an acknowledgment of it.

  * `:type` - **required** - `:"session.input_audio.append"`
    The event type, always `session.input_audio.append`.
    Allowed values: `"session.input_audio.append"`
    Default: `"session.input_audio.append"`
  """
  @type t() :: %{__struct__: __MODULE__, audio: String.t(), type: :"session.input_audio.append"}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:audio) => String.t(),
              required(:type) => :"session.input_audio.append" | String.t()
            }
  defstruct [:audio, :type]
end
