defmodule ExOpenAI.Components.LiveSpecificImageGenParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveSpecificImageGenParam.

  ## Fields

  * `:type` - **required** - `:image_generation`
    The tool to call. Always `image_generation`.
    Allowed values: `"image_generation"`
    Default: `"image_generation"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :image_generation}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :image_generation | String.t()}
  defstruct [:type]
end
