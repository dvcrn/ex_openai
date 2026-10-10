defmodule ExOpenAI.Components.LiveMediaSessionForkParams do
  use ExOpenAI.Jason

  @moduledoc """
  Optional overrides for a stored Live session. Omitted settings are inherited. The model, voice, frontend instructions, and prior conversation come from the stored session. WebRTC negotiates its audio format; audio.format is only supported on WebSocket forks.

  ## Fields

  * `:client` - **optional** - `ExOpenAI.Components.LiveClientConfigParam.t()`

  * `:delegation` - **optional** - `ExOpenAI.Components.LiveResponsesDelegationUpdateParam.t()`

  * `:store` - **optional** - `:"Elixir.ExOpenAI.Components.properties-store".t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client: ExOpenAI.Components.LiveClientConfigParam.t() | nil,
          delegation: ExOpenAI.Components.LiveResponsesDelegationUpdateParam.t() | nil,
          store: :"Elixir.ExOpenAI.Components.properties-store".t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client) => ExOpenAI.Components.LiveClientConfigParam.input(),
              optional(:delegation) =>
                ExOpenAI.Components.LiveResponsesDelegationUpdateParam.input(),
              optional(:store) => :"Elixir.ExOpenAI.Components.properties-store".input()
            }
  defstruct [:client, :delegation, :store]
end
