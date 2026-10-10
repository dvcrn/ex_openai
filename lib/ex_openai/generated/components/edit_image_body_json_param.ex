defmodule ExOpenAI.Components.EditImageBodyJsonParam do
  use ExOpenAI.Jason

  @moduledoc """
  JSON request body for image edits.

  Use `images` (array of `ImageRefParam`) instead of multipart `image` uploads.
  You can reference images via external URLs, data URLs, or uploaded file IDs.
  JSON edits support GPT image models.


  ## Fields

  * `:background` - **optional** - `:transparent | :opaque | :auto | nil`
    Set the background of the generated image output. `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08` snapshots, support `opaque` and `transparent` backgrounds. Transparent backgrounds are available for supported GPT Image models. For `gpt-image-2` and `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`, set the output format to `png` or `webp`.
    Default: `"auto"`

  * `:images` - **required** - `list(ExOpenAI.Components.ImageRefParam.t())`
    Input image references to edit.
  For GPT image models, you can provide up to 16 images.
    Constraints: minItems: 1, maxItems: 16

  * `:input_fidelity` - **optional** - `:high | :low | nil`
    Control how much effort the model will exert to match the style and features, especially facial features, of input images. Supports `high` and `low` on `gpt-image-1` and `gpt-image-1.5`; `gpt-image-1-mini` supports only `low`. For `gpt-image-2`, omit this parameter. Defaults to `low` on supported models.

  * `:mask` - **optional** - `ExOpenAI.Components.ImageRefParam.t()`

  * `:model` - **optional** - `String.t() | :"gpt-image-1.5" | :"gpt-image-2" | :"gpt-image-2-2026-04-21" | :"gpt-image-2.5-sunburst" | :"gpt-image-2.5-sunburst-2026-09-08" | :"gpt-image-2.5-flare" | :"gpt-image-2.5-flare-2026-09-08" | :"gpt-image-1" | :"gpt-image-1-mini" | :"chatgpt-image-latest" | nil`
    The GPT image model to use for image editing, including `gpt-image-2`, its dated snapshot `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and `gpt-image-2.5-flare-2026-09-08`. Defaults to `gpt-image-2.5-sunburst`.
    Default: `"gpt-image-2.5-sunburst"`

  * `:moderation` - **optional** - `:low | :auto | nil`
    Moderation level for GPT image models.
    Default: `"auto"`

  * `:n` - **optional** - `integer() | nil`
    The number of edited images to generate.
    Default: `1`

  * `:output_compression` - **optional** - `integer() | nil`
    Compression level for `jpeg` or `webp` output.

  * `:output_format` - **optional** - `:png | :jpeg | :webp | nil`
    Output image format. Supported for GPT image models.
    Default: `"png"`

  * `:partial_images` - **optional** - `ExOpenAI.Components.PartialImages.t()`

  * `:prompt` - **required** - `String.t()`
    A text description of the desired image edit.
    Constraints: minLength: 1, maxLength: 32000

  * `:quality` - **optional** - `:low | :medium | :high | :xhigh | :max | :auto | nil`
    Output quality for GPT image models. The GPT image models support `low`, `medium`,
  and `high`. `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their
  `2026-09-08` snapshots, also support `xhigh` and `max`. Defaults to `auto`.
    Default: `"auto"`

  * `:size` - **optional** - `String.t() | :auto | :"1024x1024" | :"1536x1024" | :"1024x1536" | nil`
    The size of the generated images. For `gpt-image-2`, `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and `gpt-image-2.5-flare-2026-09-08`, arbitrary resolutions are supported as `WIDTHxHEIGHT` strings, for example `1536x864`. Width and height must both be divisible by 16 and the requested aspect ratio must be between 1:3 and 3:1. Resolutions above `2560x1440` are experimental, and the maximum supported resolution is `3840x2160`. The requested size must also satisfy the model's current pixel and edge limits. The standard sizes `1024x1024`, `1536x1024`, and `1024x1536` are supported by the GPT image models; `auto` is supported for models that allow automatic sizing.
    Default: `"auto"`

  * `:stream` - **optional** - `boolean() | nil`
    Stream partial image results as events.
    Default: `false`

  * `:user` - **optional** - `String.t()`
    A unique identifier representing your end-user, which can help OpenAI
  monitor and detect abuse.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          background: (((:transparent | :opaque) | :auto) | nil) | nil,
          images: list(ExOpenAI.Components.ImageRefParam.t()),
          input_fidelity: ((:high | :low) | nil) | nil,
          mask: ExOpenAI.Components.ImageRefParam.t() | nil,
          model:
            ((String.t()
              | ((((((((:"gpt-image-1.5" | :"gpt-image-2") | :"gpt-image-2-2026-04-21")
                      | :"gpt-image-2.5-sunburst")
                     | :"gpt-image-2.5-sunburst-2026-09-08")
                    | :"gpt-image-2.5-flare")
                   | :"gpt-image-2.5-flare-2026-09-08")
                  | :"gpt-image-1")
                 | :"gpt-image-1-mini")
              | :"chatgpt-image-latest")
             | nil)
            | nil,
          moderation: ((:low | :auto) | nil) | nil,
          n: (integer() | nil) | nil,
          output_compression: (integer() | nil) | nil,
          output_format: (((:png | :jpeg) | :webp) | nil) | nil,
          partial_images: ExOpenAI.Components.PartialImages.t() | nil,
          prompt: String.t(),
          quality: ((((((:low | :medium) | :high) | :xhigh) | :max) | :auto) | nil) | nil,
          size:
            ((String.t() | ((:auto | :"1024x1024") | :"1536x1024") | :"1024x1536") | nil) | nil,
          stream: (boolean() | nil) | nil,
          user: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:background) => (((:transparent | :opaque) | :auto) | String.t()) | nil,
              required(:images) => list(ExOpenAI.Components.ImageRefParam.input()),
              optional(:input_fidelity) => ((:high | :low) | String.t()) | nil,
              optional(:mask) => ExOpenAI.Components.ImageRefParam.input(),
              optional(:model) =>
                (String.t()
                 | (((((((((:"gpt-image-1.5" | :"gpt-image-2") | :"gpt-image-2-2026-04-21")
                          | :"gpt-image-2.5-sunburst")
                         | :"gpt-image-2.5-sunburst-2026-09-08")
                        | :"gpt-image-2.5-flare")
                       | :"gpt-image-2.5-flare-2026-09-08")
                      | :"gpt-image-1")
                     | :"gpt-image-1-mini")
                    | :"chatgpt-image-latest")
                 | String.t())
                | nil,
              optional(:moderation) => ((:low | :auto) | String.t()) | nil,
              optional(:n) => integer() | nil,
              optional(:output_compression) => integer() | nil,
              optional(:output_format) => (((:png | :jpeg) | :webp) | String.t()) | nil,
              optional(:partial_images) => ExOpenAI.Components.PartialImages.input(),
              required(:prompt) => String.t(),
              optional(:quality) =>
                ((((((:low | :medium) | :high) | :xhigh) | :max) | :auto) | String.t()) | nil,
              optional(:size) =>
                (String.t()
                 | (((:auto | :"1024x1024") | :"1536x1024") | :"1024x1536")
                 | String.t())
                | nil,
              optional(:stream) => boolean() | nil,
              optional(:user) => String.t()
            }
  defstruct [
    :background,
    :images,
    :input_fidelity,
    :mask,
    :model,
    :moderation,
    :n,
    :output_compression,
    :output_format,
    :partial_images,
    :prompt,
    :quality,
    :size,
    :stream,
    :user
  ]
end
