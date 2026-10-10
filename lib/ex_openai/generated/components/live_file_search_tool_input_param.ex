defmodule ExOpenAI.Components.LiveFileSearchToolInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveFileSearchToolInputParam.

  ## Fields

  * `:type` - **required** - `:file_search`
    Allowed values: `"file_search"`
    Default: `"file_search"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :file_search}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :file_search | String.t()}
  defstruct [:type]
end
