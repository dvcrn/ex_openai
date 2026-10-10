defmodule ExOpenAI.Components.LiveCallAcceptSession do
  use ExOpenAI.Jason

  @moduledoc """
  Startup configuration for accepting an incoming Live SIP call. Follow the [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting) when writing frontend and backend instructions.

  ## Fields

  * `:audio` - **optional** - `ExOpenAI.Components.LiveMediaSessionAudioParam.t()`
    Startup audio output configuration. SIP negotiates the media format; audio.format is only accepted for primary WebSockets. Voice cannot change after startup.

  * `:delegation` - **optional** - `:"Elixir.ExOpenAI.Components.delegation".t()`

  * `:input` - **optional** - `:"Elixir.ExOpenAI.Components.input".t()`

  * `:instructions` - **optional** - `:"Elixir.ExOpenAI.Components.instructions".t()`

  * `:model` - **required** - `ExOpenAI.Components.ModelIdsLive.t()`
    The Live model to use for the accepted call.
    Constraints: minLength: 1

  * `:store` - **optional** - `:"Elixir.ExOpenAI.Components.store".t()`

  * `:type` - **required** - `:live`
    The session type. Always `live`.
    Allowed values: `"live"`
    Default: `"live"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          audio: ExOpenAI.Components.LiveMediaSessionAudioParam.t() | nil,
          delegation: :"Elixir.ExOpenAI.Components.delegation".t() | nil,
          input: :"Elixir.ExOpenAI.Components.input".t() | nil,
          instructions: :"Elixir.ExOpenAI.Components.instructions".t() | nil,
          model: ExOpenAI.Components.ModelIdsLive.t(),
          store: :"Elixir.ExOpenAI.Components.store".t() | nil,
          type: :live
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:audio) => ExOpenAI.Components.LiveMediaSessionAudioParam.input(),
              optional(:delegation) => :"Elixir.ExOpenAI.Components.delegation".input(),
              optional(:input) => :"Elixir.ExOpenAI.Components.input".input(),
              optional(:instructions) => :"Elixir.ExOpenAI.Components.instructions".input(),
              required(:model) => ExOpenAI.Components.ModelIdsLive.input(),
              optional(:store) => :"Elixir.ExOpenAI.Components.store".input(),
              required(:type) => :live | String.t()
            }
  defstruct [:audio, :delegation, :input, :instructions, :model, :store, :type]
end
