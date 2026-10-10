defmodule ExOpenAI.Components.LiveMediaSessionAudioParam do
  use ExOpenAI.Jason

  @moduledoc """
  Startup audio output configuration. WebRTC and SIP negotiate the media format; audio.format is only accepted for primary WebSockets. Voice cannot change after startup.

  ## Fields

  * `:output` - **optional** - `ExOpenAI.Components.LiveInitialSessionAudioOutputParam.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          output: ExOpenAI.Components.LiveInitialSessionAudioOutputParam.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{optional(:output) => ExOpenAI.Components.LiveInitialSessionAudioOutputParam.input()}
  defstruct [:output]
end
