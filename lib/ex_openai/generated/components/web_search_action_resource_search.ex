defmodule ExOpenAI.Components.WebSearchActionResourceSearch do
  use ExOpenAI.Jason

  @moduledoc """
  A search query or group of search queries.

  ## Fields

  * `:queries` - **required** - `list(String.t()) | nil`
    The search queries, when multiple queries were used.
    Constraints: minItems: 0, maxItems: 2000

  * `:query` - **required** - `String.t() | nil`
    The search query, when a single query was used.
    Constraints: minLength: 0

  * `:type` - **required** - `:search`
    The type of the object. Always `search`.
    Allowed values: `"search"`
    Default: `"search"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          queries: list(String.t()) | nil,
          query: String.t() | nil,
          type: :search
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:queries) => list(String.t()) | nil,
              required(:query) => String.t() | nil,
              required(:type) => :search | String.t()
            }
  defstruct [:queries, :query, :type]
end
