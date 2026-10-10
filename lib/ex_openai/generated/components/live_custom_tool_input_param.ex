defmodule ExOpenAI.Components.LiveCustomToolInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveCustomToolInputParam.

  ## Fields

  * `:type` - **required** - `:custom`
    Allowed values: `"custom"`
    Default: `"custom"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :custom}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :custom | String.t()}
  defstruct [:type]
end
