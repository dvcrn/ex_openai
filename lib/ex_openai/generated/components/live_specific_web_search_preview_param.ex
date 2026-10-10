defmodule ExOpenAI.Components.LiveSpecificWebSearchPreviewParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveSpecificWebSearchPreviewParam.

  ## Fields

  * `:type` - **required** - `:web_search_preview`
    The tool to call. Always `web_search_preview`.
    Allowed values: `"web_search_preview"`
    Default: `"web_search_preview"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :web_search_preview}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :web_search_preview | String.t()}
  defstruct [:type]
end
