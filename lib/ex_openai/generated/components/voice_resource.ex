defmodule ExOpenAI.Components.VoiceResource do
  use ExOpenAI.Jason

  @moduledoc """
  A custom voice that can be used for audio output.

  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp (in seconds) for when the voice was created.
    Format: `unixtime`

  * `:id` - **required** - `String.t()`
    The voice identifier, which can be referenced in API endpoints.

  * `:name` - **required** - `String.t()`
    The name of the voice.

  * `:object` - **required** - `:"audio.voice"`
    The object type, which is always `audio.voice`.
    Allowed values: `"audio.voice"`

  * `:type` - **required** - `:audio_sample`
    How the voice was created.
    Allowed values: `"audio_sample"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          id: String.t(),
          name: String.t(),
          object: :"audio.voice",
          type: :audio_sample
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:id) => String.t(),
              required(:name) => String.t(),
              required(:object) => :"audio.voice" | String.t(),
              required(:type) => :audio_sample | String.t()
            }
  defstruct [:created_at, :id, :name, :object, :type]
end
