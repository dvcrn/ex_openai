defmodule ExOpenAI.Components.LiveServerEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Server events for Live. Response lifecycle events are wrapped inside response.event; dispatch the nested event by its full type and tolerate new response event types. Follow the [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting) when designing the conversation and delegation policy.
  """
  @type t() :: %{__struct__: __MODULE__}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | map()
  defstruct []
end
