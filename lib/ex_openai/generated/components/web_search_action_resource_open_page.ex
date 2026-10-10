defmodule ExOpenAI.Components.WebSearchActionResourceOpenPage do
  use ExOpenAI.Jason

  @moduledoc """
  Opens a web page.

  ## Fields

  * `:type` - **required** - `:open_page`
    The type of the object. Always `open_page`.
    Allowed values: `"open_page"`
    Default: `"open_page"`

  * `:url` - **required** - `String.t() | nil`
    The URL of the page that was opened.
    Constraints: minLength: 0
  """
  @type t() :: %{__struct__: __MODULE__, type: :open_page, url: String.t() | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:type) => :open_page | String.t(), required(:url) => String.t() | nil}
  defstruct [:type, :url]
end
