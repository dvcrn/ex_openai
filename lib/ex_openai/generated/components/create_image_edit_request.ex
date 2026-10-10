defmodule ExOpenAI.Components.CreateImageEditRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema CreateImageEditRequest.

  ## Fields

  * `:background` - **optional** - `:transparent | :opaque | :auto | nil`
    Set the background of the generated image(s). This parameter is only supported for
  the GPT image models. Must be one of `transparent`, `opaque`, or `auto` (default
  value). When `auto` is used, the model will automatically determine the best
  background for the image.

  `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
  snapshots, support `opaque` and `transparent` backgrounds. Transparent backgrounds
  are available for supported GPT Image models. For `gpt-image-2` and
  `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
  set the output format to `png` or `webp`.
    Default: `"auto"`

  * `:image` - **required** - `binary() | list(binary())`
    The image(s) to edit. Must be a supported image file or an array of images.

  For the GPT image models (`gpt-image-1`, `gpt-image-1-mini`, `gpt-image-1.5`,
  `gpt-image-2`, `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
  `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
  `gpt-image-2.5-flare-2026-09-08`), each image should be a `png`, `webp`, or `jpg`
  file less than 50MB. You can provide up to 16 images. `chatgpt-image-latest`
  follows the same input constraints as GPT image models.

  * `:input_fidelity` - **optional** - `ExOpenAI.Components.InputFidelity.t() | nil`

  * `:mask` - **optional** - `binary()`
    An additional image whose fully transparent areas (e.g. where alpha is zero) indicate where `image` should be edited. If there are multiple images provided, the mask will be applied on the first image. Must be a valid PNG file, less than 4MB, and have the same dimensions as `image`.
    Format: `binary`

  * `:model` - **required** - `String.t() | :"gpt-image-1.5" | :"gpt-image-2" | :"gpt-image-2-2026-04-21" | :"gpt-image-2.5-sunburst" | :"gpt-image-2.5-sunburst-2026-09-08" | :"gpt-image-2.5-flare" | :"gpt-image-2.5-flare-2026-09-08" | :"gpt-image-1" | :"gpt-image-1-mini" | :"chatgpt-image-latest" | :"dall-e-2"`
    The GPT image model to use for image editing (`gpt-image-1`, `gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`, `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, `gpt-image-2.5-flare-2026-09-08`, or `chatgpt-image-latest`).

  * `:n` - **optional** - `integer() | nil`
    The number of images to generate. Must be between 1 and 10.
    Default: `1`
    Constraints: minimum: 1, maximum: 10

  * `:output_compression` - **optional** - `integer() | nil`
    The compression level (0-100%) for the generated images. This parameter
  is only supported for the GPT image models with the `webp` or `jpeg` output
  formats, and defaults to 100.
    Default: `100`

  * `:output_format` - **optional** - `:png | :jpeg | :webp | nil`
    The format in which the generated images are returned. This parameter is
  only supported for the GPT image models. Must be one of `png`, `jpeg`, or `webp`.
  The default value is `png`.
    Default: `"png"`

  * `:partial_images` - **optional** - `ExOpenAI.Components.PartialImages.t()`

  * `:prompt` - **required** - `String.t()`
    A text description of the desired image(s). The maximum length is 32000 characters for the GPT image models.

  * `:quality` - **optional** - `:low | :medium | :high | :xhigh | :max | :auto | :standard | nil`
    The quality of the image that will be generated for GPT image models. The GPT image models support `low`, `medium`, and `high`. `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08` snapshots, also support `xhigh` and `max`. Defaults to `auto`.
    Default: `"auto"`

  * `:response_format` - **optional** - `:url | :b64_json | nil`
    Legacy response format parameter for retired image models. Unsupported for GPT image models, which always return base64-encoded images.
    Allowed values: `"url"`, `"b64_json"`

  * `:size` - **optional** - `String.t() | :"1024x1024" | :"1536x1024" | :"1024x1536" | :auto | :"256x256" | :"512x512" | nil`
    The size of the generated images. Defaults to `auto`. For `gpt-image-2`, `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and `gpt-image-2.5-flare-2026-09-08`, arbitrary resolutions are supported as `WIDTHxHEIGHT` strings, for example `1536x864`. Width and height must both be divisible by 16 and the requested aspect ratio must be between 1:3 and 3:1. Resolutions above `2560x1440` are experimental, and the maximum supported resolution is `3840x2160`. The requested size must also satisfy the model's current pixel and edge limits. The standard sizes `1024x1024`, `1536x1024`, and `1024x1536` are supported by the GPT image models; `auto` is supported for models that allow automatic sizing.
    Default: `"auto"`

  * `:stream` - **optional** - `boolean() | nil`
    Edit the image in streaming mode. Defaults to `false`. See the
  [Image generation guide](https://developers.openai.com/api/docs/guides/image-generation) for more information.
    Default: `false`

  * `:user` - **optional** - `String.t()`
    A unique identifier representing your end-user, which can help OpenAI to monitor and detect abuse. [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
  """
  @type t() :: %{
          __struct__: __MODULE__,
          background: (((:transparent | :opaque) | :auto) | nil) | nil,
          image: binary() | list(binary()),
          input_fidelity: (ExOpenAI.Components.InputFidelity.t() | nil) | nil,
          mask: binary() | nil,
          model:
            String.t()
            | (((((((((:"gpt-image-1.5" | :"gpt-image-2") | :"gpt-image-2-2026-04-21")
                     | :"gpt-image-2.5-sunburst")
                    | :"gpt-image-2.5-sunburst-2026-09-08")
                   | :"gpt-image-2.5-flare")
                  | :"gpt-image-2.5-flare-2026-09-08")
                 | :"gpt-image-1")
                | :"gpt-image-1-mini")
               | :"chatgpt-image-latest")
            | :"dall-e-2",
          n: integer() | nil,
          output_compression: integer() | nil,
          output_format: (((:png | :jpeg) | :webp) | nil) | nil,
          partial_images: ExOpenAI.Components.PartialImages.t() | nil,
          prompt: String.t(),
          quality:
            (((((((:low | :medium) | :high) | :xhigh) | :max) | :auto) | :standard) | nil) | nil,
          response_format: (:url | :b64_json) | nil,
          size:
            ((String.t()
              | ((((:"1024x1024" | :"1536x1024") | :"1024x1536") | :auto) | :"256x256")
              | :"512x512")
             | nil)
            | nil,
          stream: boolean() | nil,
          user: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:background) => (((:transparent | :opaque) | :auto) | String.t()) | nil,
              required(:image) =>
                (binary() | {String.t(), binary()}) | list(binary() | {String.t(), binary()}),
              optional(:input_fidelity) => ExOpenAI.Components.InputFidelity.input() | nil,
              optional(:mask) => binary() | {String.t(), binary()},
              required(:model) =>
                String.t()
                | ((((((((((:"gpt-image-1.5" | :"gpt-image-2") | :"gpt-image-2-2026-04-21")
                          | :"gpt-image-2.5-sunburst")
                         | :"gpt-image-2.5-sunburst-2026-09-08")
                        | :"gpt-image-2.5-flare")
                       | :"gpt-image-2.5-flare-2026-09-08")
                      | :"gpt-image-1")
                     | :"gpt-image-1-mini")
                    | :"chatgpt-image-latest")
                   | :"dall-e-2")
                | String.t(),
              optional(:n) => integer() | nil,
              optional(:output_compression) => integer() | nil,
              optional(:output_format) => (((:png | :jpeg) | :webp) | String.t()) | nil,
              optional(:partial_images) => ExOpenAI.Components.PartialImages.input(),
              required(:prompt) => String.t(),
              optional(:quality) =>
                (((((((:low | :medium) | :high) | :xhigh) | :max) | :auto) | :standard)
                 | String.t())
                | nil,
              optional(:response_format) => (((:url | :b64_json) | nil) | String.t()) | nil,
              optional(:size) =>
                (String.t()
                 | (((((:"1024x1024" | :"1536x1024") | :"1024x1536") | :auto) | :"256x256")
                    | :"512x512")
                 | String.t())
                | nil,
              optional(:stream) => boolean() | nil,
              optional(:user) => String.t()
            }
  defstruct [
    :background,
    :image,
    :input_fidelity,
    :mask,
    :model,
    :n,
    :output_compression,
    :output_format,
    :partial_images,
    :prompt,
    :quality,
    :response_format,
    :size,
    :stream,
    :user
  ]
end
