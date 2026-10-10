defmodule ExOpenAI.Components.ImageGenCompletedEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Emitted when image generation has completed and the final image is available.


  ## Fields

  * `:b64_json` - **required** - `String.t()`
    Base64-encoded image data, suitable for rendering as an image.

  * `:background` - **required** - `:transparent | :opaque | :auto`
    The background setting for the generated image.
    Allowed values: `"transparent"`, `"opaque"`, `"auto"`

  * `:created_at` - **required** - `integer()`
    The Unix timestamp when the event was created.
    Format: `unixtime`

  * `:output_format` - **required** - `:png | :webp | :jpeg`
    The output format for the generated image.
    Allowed values: `"png"`, `"webp"`, `"jpeg"`

  * `:quality` - **required** - `:low | :medium | :high | :xhigh | :max | :auto`
    The quality setting for the generated image.
    Allowed values: `"low"`, `"medium"`, `"high"`, `"xhigh"`, `"max"`, `"auto"`

  * `:size` - **required** - `String.t() | :"1024x1024" | :"1024x1536" | :"1536x1024" | :auto`
    The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.

  * `:type` - **required** - `:"image_generation.completed"`
    The type of the event. Always `image_generation.completed`.
    Allowed values: `"image_generation.completed"`

  * `:usage` - **required** - `ExOpenAI.Components.ImagesUsage.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          b64_json: String.t(),
          background: (:transparent | :opaque) | :auto,
          created_at: integer(),
          output_format: (:png | :webp) | :jpeg,
          quality: ((((:low | :medium) | :high) | :xhigh) | :max) | :auto,
          size: String.t() | ((:"1024x1024" | :"1024x1536") | :"1536x1024") | :auto,
          type: :"image_generation.completed",
          usage: ExOpenAI.Components.ImagesUsage.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:b64_json) => String.t(),
              required(:background) => ((:transparent | :opaque) | :auto) | String.t(),
              required(:created_at) => integer(),
              required(:output_format) => ((:png | :webp) | :jpeg) | String.t(),
              required(:quality) =>
                (((((:low | :medium) | :high) | :xhigh) | :max) | :auto) | String.t(),
              required(:size) =>
                String.t() | (((:"1024x1024" | :"1024x1536") | :"1536x1024") | :auto) | String.t(),
              required(:type) => :"image_generation.completed" | String.t(),
              required(:usage) => ExOpenAI.Components.ImagesUsage.input()
            }
  defstruct [:b64_json, :background, :created_at, :output_format, :quality, :size, :type, :usage]
end
