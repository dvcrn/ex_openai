defmodule ExOpenAI.Components.PersistedAgentToolResourceWebSearch do
  use ExOpenAI.Jason

  @moduledoc """
  Web search.

  ## Fields

  * `:allowed_domains` - **required** - `list(String.t()) | nil`
    Allowed search domains, or `null` when the search is unrestricted.
    Constraints: minItems: 0, maxItems: 2000

  * `:context_size` - **required** - `ExOpenAI.Components.WebSearchContextSizeResource.t()`
    The amount of search context made available to the model. Defaults to `medium`.

  * `:location` - **required** - `ExOpenAI.Components.WebSearchLocationResource.t() | nil`
    Approximate location used to localize search results, if provided.

  * `:mode` - **required** - `ExOpenAI.Components.WebSearchModeResource.t()`
    The source used for web search results.

  * `:type` - **required** - `:web_search`
    The type of the object. Always `web_search`.
    Allowed values: `"web_search"`
    Default: `"web_search"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          allowed_domains: list(String.t()) | nil,
          context_size: ExOpenAI.Components.WebSearchContextSizeResource.t(),
          location: ExOpenAI.Components.WebSearchLocationResource.t() | nil,
          mode: ExOpenAI.Components.WebSearchModeResource.t(),
          type: :web_search
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:allowed_domains) => list(String.t()) | nil,
              required(:context_size) => ExOpenAI.Components.WebSearchContextSizeResource.input(),
              required(:location) => ExOpenAI.Components.WebSearchLocationResource.input() | nil,
              required(:mode) => ExOpenAI.Components.WebSearchModeResource.input(),
              required(:type) => :web_search | String.t()
            }
  defstruct [:allowed_domains, :context_size, :location, :mode, :type]
end
