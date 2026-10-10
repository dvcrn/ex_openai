defmodule ExOpenAI.Components.WebSearchCallItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A web search call produced by the agent.

  ## Fields

  * `:action` - **required** - `ExOpenAI.Components.WebSearchActionResource.t() | nil`
    The action performed by the web search tool.

  * `:id` - **required** - `String.t()`
    The ID of the web search call.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.OutputItemStatusResource.t()`
    The status of the web search call.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:web_search_call`
    The item type. Always `web_search_call`.
    Allowed values: `"web_search_call"`
    Default: `"web_search_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          action: ExOpenAI.Components.WebSearchActionResource.t() | nil,
          id: String.t(),
          status: ExOpenAI.Components.OutputItemStatusResource.t(),
          turn_id: String.t(),
          type: :web_search_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:action) => ExOpenAI.Components.WebSearchActionResource.input() | nil,
              required(:id) => String.t(),
              required(:status) => ExOpenAI.Components.OutputItemStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :web_search_call | String.t()
            }
  defstruct [:action, :id, :status, :turn_id, :type]
end
