defmodule ExOpenAI.Components.PersistedAgentToolConfigParamWebSearch do
  use ExOpenAI.Jason

  @moduledoc """
  Web search.

  ## Fields

  * `:allowed_domains` - **optional** - `list(String.t()) | nil`
    Domains the search may include.
    Constraints: minItems: 0, maxItems: 16384

  * `:context_size` - **optional** - `ExOpenAI.Components.WebSearchContextSizeParam.t() | nil`
    The amount of search context made available to the model. Defaults to `medium`.

  * `:location` - **optional** - `ExOpenAI.Components.WebSearchLocationParam.t() | nil`
    Approximate location used to localize search results.

  * `:mode` - **optional** - `ExOpenAI.Components.WebSearchModeParam.t() | nil`
    The source used for web search results. Defaults to `live`.

  * `:type` - **required** - `:web_search`
    The type of the object. Always `web_search`.
    Allowed values: `"web_search"`
    Default: `"web_search"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          allowed_domains: list(String.t()) | nil,
          context_size: (ExOpenAI.Components.WebSearchContextSizeParam.t() | nil) | nil,
          location: (ExOpenAI.Components.WebSearchLocationParam.t() | nil) | nil,
          mode: (ExOpenAI.Components.WebSearchModeParam.t() | nil) | nil,
          type: :web_search
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:allowed_domains) => list(String.t()) | nil,
              optional(:context_size) =>
                ExOpenAI.Components.WebSearchContextSizeParam.input() | nil,
              optional(:location) => ExOpenAI.Components.WebSearchLocationParam.input() | nil,
              optional(:mode) => ExOpenAI.Components.WebSearchModeParam.input() | nil,
              required(:type) => :web_search | String.t()
            }
  defstruct [:allowed_domains, :context_size, :location, :mode, :type]
end
