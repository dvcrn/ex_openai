defmodule ExOpenAI.Components.WebSearchToolCall do
  use ExOpenAI.Jason

  @moduledoc """
  The results of a web search tool call. See the
  [web search guide](https://developers.openai.com/api/docs/guides/tools-web-search) for more information.


  ## Fields

  * `:action` - **optional** - `map()`
    An object describing the specific action taken in this web search call.
  Includes details on how the model used the web (search, open_page, find_in_page).

  * `:id` - **required** - `String.t()`
    The unique ID of the web search tool call.

  * `:status` - **required** - `ExOpenAI.Components.WebSearchCallStatus.t()`
    The status of the web search tool call.

  * `:type` - **required** - `:web_search_call`
    The type of the web search tool call. Always `web_search_call`.
    Allowed values: `"web_search_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          action: map() | nil,
          id: String.t(),
          status: ExOpenAI.Components.WebSearchCallStatus.t(),
          type: :web_search_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:action) =>
                (ExOpenAI.Components.WebSearchActionSearch.input()
                 | ExOpenAI.Components.WebSearchActionOpenPage.input())
                | ExOpenAI.Components.WebSearchActionFind.input(),
              required(:id) => String.t(),
              required(:status) => ExOpenAI.Components.WebSearchCallStatus.input(),
              required(:type) => :web_search_call | String.t()
            }
  defstruct [:action, :id, :status, :type]
end
