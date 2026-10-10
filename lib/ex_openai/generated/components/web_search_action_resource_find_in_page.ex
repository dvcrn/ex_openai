defmodule ExOpenAI.Components.WebSearchActionResourceFindInPage do
  use ExOpenAI.Jason

  @moduledoc """
  Finds text within a web page.

  ## Fields

  * `:pattern` - **required** - `String.t() | nil`
    The text pattern that was searched for.
    Constraints: minLength: 0

  * `:type` - **required** - `:find_in_page`
    The type of the object. Always `find_in_page`.
    Allowed values: `"find_in_page"`
    Default: `"find_in_page"`

  * `:url` - **required** - `String.t() | nil`
    The URL of the page that was searched.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          pattern: String.t() | nil,
          type: :find_in_page,
          url: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:pattern) => String.t() | nil,
              required(:type) => :find_in_page | String.t(),
              required(:url) => String.t() | nil
            }
  defstruct [:pattern, :type, :url]
end
