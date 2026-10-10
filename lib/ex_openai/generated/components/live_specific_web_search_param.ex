defmodule ExOpenAI.Components.LiveSpecificWebSearchParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveSpecificWebSearchParam.

  ## Fields

  * `:type` - **required** - `:web_search`
    The tool to call. Always `web_search`.
    Allowed values: `"web_search"`
    Default: `"web_search"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :web_search}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :web_search | String.t()}
  defstruct [:type]
end
