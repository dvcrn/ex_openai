defmodule ExOpenAI.Components.CreateVoiceFromConsentRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Creates a voice from a consent recording and an audio sample. Requires multipart/form-data.

  ## Fields

  * `:audio_sample` - **required** - `binary()`
    The sample audio recording file. Maximum size is 10 MiB.

  Supported MIME types:
  `audio/mpeg`, `audio/wav`, `audio/x-wav`, `audio/ogg`, `audio/aac`, `audio/flac`, `audio/webm`, `audio/mp4`.
    Format: `binary`

  * `:consent` - **required** - `String.t()`
    The consent recording ID (for example, `cons_1234`).

  * `:name` - **required** - `String.t()`
    The name of the new voice.
    Constraints: minLength: 1, maxLength: 256

  * `:type` - **optional** - `:audio_sample`
    The voice creation method. Defaults to `audio_sample` when omitted.
    Allowed values: `"audio_sample"`
    Default: `"audio_sample"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          audio_sample: binary(),
          consent: String.t(),
          name: String.t(),
          type: :audio_sample | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:audio_sample) => binary() | {String.t(), binary()},
              required(:consent) => String.t(),
              required(:name) => String.t(),
              optional(:type) => :audio_sample | String.t()
            }
  defstruct [:audio_sample, :consent, :name, :type]
end
