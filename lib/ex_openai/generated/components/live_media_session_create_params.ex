defmodule ExOpenAI.Components.LiveMediaSessionCreateParams do
  use ExOpenAI.Jason

  @moduledoc """
  Startup configuration for a Live media session. Follow the [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting) when writing frontend instructions and the backend prompt under delegation.responses.instructions.

  ## Fields

  * `:audio` - **optional** - `ExOpenAI.Components.LiveMediaSessionAudioParam.t()`
    Startup audio configuration. WebRTC and SIP negotiate their audio format on the media transport.

  * `:client` - **optional** - `ExOpenAI.Components.LiveClientConfigParam.t()`

  * `:delegation` - **optional** - `:"Elixir.ExOpenAI.Components.delegation".t()`

  * `:input` - **optional** - `:"Elixir.ExOpenAI.Components.input".t()`

  * `:instructions` - **optional** - `:"Elixir.ExOpenAI.Components.instructions".t()`

  * `:model` - **required** - `ExOpenAI.Components.ModelIdsLive.t()`

  * `:store` - **optional** - `:"Elixir.ExOpenAI.Components.store".t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          audio: ExOpenAI.Components.LiveMediaSessionAudioParam.t() | nil,
          client: ExOpenAI.Components.LiveClientConfigParam.t() | nil,
          delegation: :"Elixir.ExOpenAI.Components.delegation".t() | nil,
          input: :"Elixir.ExOpenAI.Components.input".t() | nil,
          instructions: :"Elixir.ExOpenAI.Components.instructions".t() | nil,
          model: ExOpenAI.Components.ModelIdsLive.t(),
          store: :"Elixir.ExOpenAI.Components.store".t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:audio) => ExOpenAI.Components.LiveMediaSessionAudioParam.input(),
              optional(:client) => ExOpenAI.Components.LiveClientConfigParam.input(),
              optional(:delegation) => :"Elixir.ExOpenAI.Components.delegation".input(),
              optional(:input) => :"Elixir.ExOpenAI.Components.input".input(),
              optional(:instructions) => :"Elixir.ExOpenAI.Components.instructions".input(),
              required(:model) => ExOpenAI.Components.ModelIdsLive.input(),
              optional(:store) => :"Elixir.ExOpenAI.Components.store".input()
            }
  defstruct [:audio, :client, :delegation, :input, :instructions, :model, :store]
end
