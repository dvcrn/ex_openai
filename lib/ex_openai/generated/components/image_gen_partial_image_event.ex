defmodule ExOpenAI.Components.ImageGenPartialImageEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when a partial image is available during image generation streaming.


  ## Fields

  * `:b64_json` - **required** - `String.t()`
    Base64-encoded partial image data, suitable for rendering as an image.

  * `:background` - **required** - `:transparent | :opaque | :auto`
    The background setting for the requested image.
    Allowed values: `"transparent"`, `"opaque"`, `"auto"`

  * `:created_at` - **required** - `integer()`
    The Unix timestamp when the event was created.
    Format: `unixtime`

  * `:output_format` - **required** - `:png | :webp | :jpeg`
    The output format for the requested image.
    Allowed values: `"png"`, `"webp"`, `"jpeg"`

  * `:partial_image_index` - **required** - `integer()`
    0-based index for the partial image (streaming).

  * `:quality` - **required** - `:low | :medium | :high | :xhigh | :max | :auto`
    The quality setting for the requested image.
    Allowed values: `"low"`, `"medium"`, `"high"`, `"xhigh"`, `"max"`, `"auto"`

  * `:size` - **required** - `String.t() | :"1024x1024" | :"1024x1536" | :"1536x1024" | :auto`
    The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.

  * `:type` - **required** - `:"image_generation.partial_image"`
    The type of the event. Always `image_generation.partial_image`.
    Allowed values: `"image_generation.partial_image"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          b64_json: String.t(),
          background: (:transparent | :opaque) | :auto,
          created_at: integer(),
          output_format: (:png | :webp) | :jpeg,
          partial_image_index: integer(),
          quality: ((((:low | :medium) | :high) | :xhigh) | :max) | :auto,
          size: String.t() | ((:"1024x1024" | :"1024x1536") | :"1536x1024") | :auto,
          type: :"image_generation.partial_image"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:b64_json) => String.t(),
              required(:background) => ((:transparent | :opaque) | :auto) | String.t(),
              required(:created_at) => integer(),
              required(:output_format) => ((:png | :webp) | :jpeg) | String.t(),
              required(:partial_image_index) => integer(),
              required(:quality) =>
                (((((:low | :medium) | :high) | :xhigh) | :max) | :auto) | String.t(),
              required(:size) =>
                String.t() | (((:"1024x1024" | :"1024x1536") | :"1536x1024") | :auto) | String.t(),
              required(:type) => :"image_generation.partial_image" | String.t()
            }
  defstruct [
    :b64_json,
    :background,
    :created_at,
    :output_format,
    :partial_image_index,
    :quality,
    :size,
    :type
  ]
end
