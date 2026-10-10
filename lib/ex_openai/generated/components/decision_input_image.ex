defmodule ExOpenAI.Components.DecisionInputImage do
  use ExOpenAI.Jason

  @moduledoc """
  An image provided as a base64 data URL or a publicly accessible HTTP(S) URL. File IDs are not supported.

  ## Fields

  * `:detail` - **optional** - `ExOpenAI.Components.ImageDetailParam.t() | nil`
    The image detail level, using the selected model's image profile. Defaults to auto.
    Default: `"auto"`

  * `:image_url` - **required** - `String.t()`
    A base64-encoded image in a data URL or a publicly accessible HTTP(S) image URL.
    Constraints: minLength: 0, maxLength: 1073741824, pattern: "^(data:|https?://)"

  * `:type` - **required** - `:input_image`
    Allowed values: `"input_image"`
    Default: `"input_image"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          detail: (ExOpenAI.Components.ImageDetailParam.t() | nil) | nil,
          image_url: String.t(),
          type: :input_image
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:detail) => ExOpenAI.Components.ImageDetailParam.input() | nil,
              required(:image_url) => String.t(),
              required(:type) => :input_image | String.t()
            }
  defstruct [:detail, :image_url, :type]
end
