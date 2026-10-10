defmodule ExOpenAI.Components.ImagesResponse do
  use ExOpenAI.Jason

  @moduledoc """
  The response from the image generation endpoint.

  ## Fields

  * `:background` - **optional** - `:transparent | :opaque`
    The background parameter used for the image generation. Either `transparent` or `opaque`.
    Allowed values: `"transparent"`, `"opaque"`

  * `:created` - **required** - `integer()`
    The Unix timestamp (in seconds) of when the image was created.
    Format: `unixtime`

  * `:data` - **optional** - `list(ExOpenAI.Components.Image.t())`
    The list of generated images.

  * `:output_format` - **optional** - `:png | :webp | :jpeg`
    The output format of the image generation. Either `png`, `webp`, or `jpeg`.
    Allowed values: `"png"`, `"webp"`, `"jpeg"`

  * `:quality` - **optional** - `:low | :medium | :high | :xhigh | :max`
    The quality of the image generated. One of `low`, `medium`, `high`, `xhigh`, or `max`.
    Allowed values: `"low"`, `"medium"`, `"high"`, `"xhigh"`, `"max"`

  * `:size` - **optional** - `String.t() | :"1024x1024" | :"1024x1536" | :"1536x1024"`
    The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.

  * `:usage` - **optional** - `ExOpenAI.Components.ImageGenUsage.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          background: (:transparent | :opaque) | nil,
          created: integer(),
          data: list(ExOpenAI.Components.Image.t()) | nil,
          output_format: ((:png | :webp) | :jpeg) | nil,
          quality: ((((:low | :medium) | :high) | :xhigh) | :max) | nil,
          size: (String.t() | (:"1024x1024" | :"1024x1536") | :"1536x1024") | nil,
          usage: ExOpenAI.Components.ImageGenUsage.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:background) => (:transparent | :opaque) | String.t(),
              required(:created) => integer(),
              optional(:data) => list(ExOpenAI.Components.Image.input()),
              optional(:output_format) => ((:png | :webp) | :jpeg) | String.t(),
              optional(:quality) => ((((:low | :medium) | :high) | :xhigh) | :max) | String.t(),
              optional(:size) =>
                String.t() | ((:"1024x1024" | :"1024x1536") | :"1536x1024") | String.t(),
              optional(:usage) => ExOpenAI.Components.ImageGenUsage.input()
            }
  defstruct [:background, :created, :data, :output_format, :quality, :size, :usage]
end
