defmodule ExOpenAI.Components.InputContentResourceInputImage do
  use ExOpenAI.Jason

  @moduledoc """
  Image input recorded in a session item.

  ## Fields

  * `:image_url` - **required** - `String.t()`
    The URL of the image supplied to the agent, which may be a base64-encoded data URL.
    Constraints: minLength: 0

  * `:type` - **required** - `:input_image`
    The type of the object. Always `input_image`.
    Allowed values: `"input_image"`
    Default: `"input_image"`
  """
  @type t() :: %{__struct__: __MODULE__, image_url: String.t(), type: :input_image}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{required(:image_url) => String.t(), required(:type) => :input_image | String.t()}
  defstruct [:image_url, :type]
end
