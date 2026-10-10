defmodule ExOpenAI.Images do
  @moduledoc """
  Functions for the OpenAI images API.
  """
  (
    @doc """
    Create image edit

    Creates an edited or extended image given one or more source images and a prompt. This endpoint supports GPT Image models.

    ## Parameters

    * `image` - **required** - `binary() | {String.t(), binary()} | list(binary() | {String.t(), binary()})`
      The image(s) to edit. Must be a supported image file or an array of images.

    For the GPT image models (`gpt-image-1`, `gpt-image-1-mini`, `gpt-image-1.5`,
    `gpt-image-2`, `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
    `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
    `gpt-image-2.5-flare-2026-09-08`), each image should be a `png`, `webp`, or `jpg`
    file less than 50MB. You can provide up to 16 images. `chatgpt-image-latest`
    follows the same input constraints as GPT image models.

    * `model` - **required** - `String.t() | :"gpt-image-1.5" | :"gpt-image-2" | :"gpt-image-2-2026-04-21" | :"gpt-image-2.5-sunburst" | :"gpt-image-2.5-sunburst-2026-09-08" | :"gpt-image-2.5-flare" | :"gpt-image-2.5-flare-2026-09-08" | :"gpt-image-1" | :"gpt-image-1-mini" | :"chatgpt-image-latest" | :"dall-e-2" | String.t()`
      The GPT image model to use for image editing (`gpt-image-1`, `gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`, `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, `gpt-image-2.5-flare-2026-09-08`, or `chatgpt-image-latest`).
      Example: `"gpt-image-1.5"`

    * `prompt` - **required** - `String.t()`
      A text description of the desired image(s). The maximum length is 32000 characters for the GPT image models.
      Example: `"A cute baby sea otter wearing a beret"`

    ## Options

    * `background` - **optional** - `:transparent | :opaque | :auto | String.t() | nil`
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
      Example: `"transparent"`

    * `input_fidelity` - **optional** - `ExOpenAI.Components.InputFidelity.input() | nil`

    * `mask` - **optional** - `binary() | {String.t(), binary()}`
      An additional image whose fully transparent areas (e.g. where alpha is zero) indicate where `image` should be edited. If there are multiple images provided, the mask will be applied on the first image. Must be a valid PNG file, less than 4MB, and have the same dimensions as `image`.
      Format: `binary`

    * `n` - **optional** - `integer() | nil`
      The number of images to generate. Must be between 1 and 10.
      Default: `1`
      Constraints: minimum: 1, maximum: 10
      Example: `1`

    * `output_compression` - **optional** - `integer() | nil`
      The compression level (0-100%) for the generated images. This parameter
    is only supported for the GPT image models with the `webp` or `jpeg` output
    formats, and defaults to 100.
      Default: `100`
      Example: `100`

    * `output_format` - **optional** - `:png | :jpeg | :webp | String.t() | nil`
      The format in which the generated images are returned. This parameter is
    only supported for the GPT image models. Must be one of `png`, `jpeg`, or `webp`.
    The default value is `png`.
      Default: `"png"`
      Example: `"png"`

    * `partial_images` - **optional** - `ExOpenAI.Components.PartialImages.input()`

    * `quality` - **optional** - `:low | :medium | :high | :xhigh | :max | :auto | :standard | String.t() | nil`
      The quality of the image that will be generated for GPT image models. The GPT image models support `low`, `medium`, and `high`. `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08` snapshots, also support `xhigh` and `max`. Defaults to `auto`.
      Default: `"auto"`
      Example: `"high"`

    * `response_format` - **optional** - `:url | :b64_json | nil | String.t() | nil`
      Legacy response format parameter for retired image models. Unsupported for GPT image models, which always return base64-encoded images.
      Allowed values: `"url"`, `"b64_json"`

    * `size` - **optional** - `String.t() | :"1024x1024" | :"1536x1024" | :"1024x1536" | :auto | :"256x256" | :"512x512" | String.t() | nil`
      The size of the generated images. Defaults to `auto`. For `gpt-image-2`, `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and `gpt-image-2.5-flare-2026-09-08`, arbitrary resolutions are supported as `WIDTHxHEIGHT` strings, for example `1536x864`. Width and height must both be divisible by 16 and the requested aspect ratio must be between 1:3 and 3:1. Resolutions above `2560x1440` are experimental, and the maximum supported resolution is `3840x2160`. The requested size must also satisfy the model's current pixel and edge limits. The standard sizes `1024x1024`, `1536x1024`, and `1024x1536` are supported by the GPT image models; `auto` is supported for models that allow automatic sizing.
      Default: `"auto"`
      Example: `"1024x1024"`

    * `stream` - **optional** - `boolean() | nil`
      Edit the image in streaming mode. Defaults to `false`. See the
    [Image generation guide](https://developers.openai.com/api/docs/guides/image-generation) for more information.
      Default: `false`
      Example: `false`

    * `user` - **optional** - `String.t()`
      A unique identifier representing your end-user, which can help OpenAI to monitor and detect abuse. [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      Example: `"user-1234"`
    """
    (
      @type create_image_edit_opt() ::
              ((((((((((({:background, (((:transparent | :opaque) | :auto) | String.t()) | nil}
                         | {:input_fidelity, ExOpenAI.Components.InputFidelity.input() | nil})
                        | {:mask, binary() | {String.t(), binary()}})
                       | {:n, integer() | nil})
                      | {:output_compression, integer() | nil})
                     | {:output_format, (((:png | :jpeg) | :webp) | String.t()) | nil})
                    | {:partial_images, ExOpenAI.Components.PartialImages.input()})
                   | {:quality,
                      (((((((:low | :medium) | :high) | :xhigh) | :max) | :auto) | :standard)
                       | String.t())
                      | nil})
                  | {:response_format, (((:url | :b64_json) | nil) | String.t()) | nil})
                 | {:size,
                    (String.t()
                     | (((((:"1024x1024" | :"1536x1024") | :"1024x1536") | :auto) | :"256x256")
                        | :"512x512")
                     | String.t())
                    | nil})
                | {:stream, boolean() | nil})
               | {:user, String.t()})
              | ExOpenAI.request_option()
      @spec create_image_edit(
              image ::
                (binary() | {String.t(), binary()}) | list(binary() | {String.t(), binary()}),
              model ::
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
              prompt :: String.t(),
              opts :: [create_image_edit_opt()]
            ) :: {:ok, ExOpenAI.Components.ImagesResponse.t() | reference()} | {:error, any()}
    )

    def create_image_edit(image, model, prompt, opts \\ []) do
      url = "/images/edits"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [image: image, model: model, prompt: prompt]

      optional_body_params =
        Keyword.take(opts, [
          :background,
          :input_fidelity,
          :mask,
          :n,
          :output_compression,
          :output_format,
          :partial_images,
          :quality,
          :response_format,
          :size,
          :stream,
          :user
        ])

      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [
          :background,
          :input_fidelity,
          :mask,
          :n,
          :output_compression,
          :output_format,
          :partial_images,
          :quality,
          :response_format,
          :size,
          :stream,
          :user
        ]
        |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response =
        if Keyword.get(opts, :stream, false) do
          fn response ->
            ExOpenAI.Codegen.ResponseConverter.convert_response(
              response,
              %ExOpenAI.Codegen.DocsParser.Schema{
                ref: "#/components/schemas/ImageEditStreamEvent"
              }
            )
          end
        else
          fn response ->
            ExOpenAI.Codegen.ResponseConverter.convert_response(
              response,
              %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/ImagesResponse"}
            )
          end
        end

      body_params = ExOpenAI.Client.prepare_multipart(body_params, [:image, :mask], %{})

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"multipart/form-data",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Create image

    Creates an image given a prompt using a GPT Image model. [Learn more](https://developers.openai.com/api/docs/guides/images-vision).


    ## Parameters

    * `model` - **required** - `String.t() | :"gpt-image-1.5" | :"gpt-image-2" | :"gpt-image-2-2026-04-21" | :"gpt-image-2.5-sunburst" | :"gpt-image-2.5-sunburst-2026-09-08" | :"gpt-image-2.5-flare" | :"gpt-image-2.5-flare-2026-09-08" | :"gpt-image-1" | :"gpt-image-1-mini" | :"chatgpt-image-latest" | :"dall-e-2" | :"dall-e-3" | String.t()`
      The GPT image model to use for image generation. Specify a model explicitly. Supported models include `gpt-image-1`, `gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`, `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, `gpt-image-2.5-flare-2026-09-08`, and `chatgpt-image-latest`.
      Example: `"gpt-image-2.5-flare"`

    * `prompt` - **required** - `String.t()`
      A text description of the desired image(s). The maximum length is 32000 characters.
      Example: `"A cute baby sea otter"`

    ## Options

    * `background` - **optional** - `:transparent | :opaque | :auto | String.t() | nil`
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
      Example: `"transparent"`

    * `moderation` - **optional** - `:low | :auto | String.t() | nil`
      Control the content-moderation level for images generated by the GPT image models. Must be either `low` for less restrictive filtering or `auto` (default value).
      Default: `"auto"`
      Example: `"low"`

    * `n` - **optional** - `integer() | nil`
      The number of images to generate. Must be between 1 and 10.
      Default: `1`
      Constraints: minimum: 1, maximum: 10
      Example: `1`

    * `output_compression` - **optional** - `integer() | nil`
      The compression level (0-100%) for the generated images. This parameter is only supported for the GPT image models with the `webp` or `jpeg` output formats, and defaults to 100.
      Default: `100`
      Example: `100`

    * `output_format` - **optional** - `:png | :jpeg | :webp | String.t() | nil`
      The format in which the generated images are returned. This parameter is only supported for the GPT image models. Must be one of `png`, `jpeg`, or `webp`.
      Default: `"png"`
      Example: `"png"`

    * `partial_images` - **optional** - `ExOpenAI.Components.PartialImages.input()`

    * `quality` - **optional** - `:low | :medium | :high | :xhigh | :max | :auto | :standard | :hd | String.t() | nil`
      The quality of the image that will be generated.

    - `auto` (default value) will automatically select the best quality for the given
      model.
    - `high`, `medium` and `low` are supported for the GPT image models.
    - `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
      snapshots, also support `xhigh` and `max`.
      Default: `"auto"`
      Example: `"medium"`

    * `response_format` - **optional** - `:url | :b64_json | nil | String.t() | nil`
      Legacy response format parameter for retired image models. Unsupported for GPT image models, which always return base64-encoded images.
      Allowed values: `"url"`, `"b64_json"`

    * `size` - **optional** - `String.t() | :auto | :"1024x1024" | :"1536x1024" | :"1024x1536" | :"256x256" | :"512x512" | :"1792x1024" | :"1024x1792" | String.t() | nil`
      The size of the generated images. For `gpt-image-2`, `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and `gpt-image-2.5-flare-2026-09-08`, arbitrary resolutions are supported as `WIDTHxHEIGHT` strings, for example `1536x864`. Width and height must both be divisible by 16 and the requested aspect ratio must be between 1:3 and 3:1. Resolutions above `2560x1440` are experimental, and the maximum supported resolution is `3840x2160`. The requested size must also satisfy the model's current pixel and edge limits. The standard sizes `1024x1024`, `1536x1024`, and `1024x1536` are supported by the GPT image models; `auto` is supported for models that allow automatic sizing.
      Default: `"auto"`
      Example: `"1024x1024"`

    * `stream` - **optional** - `boolean() | nil`
      Generate the image in streaming mode. Defaults to `false`. See the
    [Image generation guide](https://developers.openai.com/api/docs/guides/image-generation) for more information.
    This parameter is only supported for the GPT image models.
      Default: `false`
      Example: `false`

    * `style` - **optional** - `:vivid | :natural | nil | String.t() | nil`
      Legacy style parameter for retired image models. Unsupported for GPT image models; describe the desired style in the prompt instead.
      Allowed values: `"vivid"`, `"natural"`
      Example: `"vivid"`

    * `user` - **optional** - `String.t()`
      A unique identifier representing your end-user, which can help OpenAI to monitor and detect abuse. [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      Example: `"user-1234"`
    """
    (
      @type create_image_opt() ::
              ((((((((((({:background, (((:transparent | :opaque) | :auto) | String.t()) | nil}
                         | {:moderation, ((:low | :auto) | String.t()) | nil})
                        | {:n, integer() | nil})
                       | {:output_compression, integer() | nil})
                      | {:output_format, (((:png | :jpeg) | :webp) | String.t()) | nil})
                     | {:partial_images, ExOpenAI.Components.PartialImages.input()})
                    | {:quality,
                       ((((((((:low | :medium) | :high) | :xhigh) | :max) | :auto) | :standard)
                         | :hd)
                        | String.t())
                       | nil})
                   | {:response_format, (((:url | :b64_json) | nil) | String.t()) | nil})
                  | {:size,
                     (String.t()
                      | (((((((:auto | :"1024x1024") | :"1536x1024") | :"1024x1536") | :"256x256")
                           | :"512x512")
                          | :"1792x1024")
                         | :"1024x1792")
                      | String.t())
                     | nil})
                 | {:stream, boolean() | nil})
                | {:style, (((:vivid | :natural) | nil) | String.t()) | nil})
               | {:user, String.t()})
              | ExOpenAI.request_option()
      @spec create_image(
              model ::
                String.t()
                | (((((((((((:"gpt-image-1.5" | :"gpt-image-2") | :"gpt-image-2-2026-04-21")
                           | :"gpt-image-2.5-sunburst")
                          | :"gpt-image-2.5-sunburst-2026-09-08")
                         | :"gpt-image-2.5-flare")
                        | :"gpt-image-2.5-flare-2026-09-08")
                       | :"gpt-image-1")
                      | :"gpt-image-1-mini")
                     | :"chatgpt-image-latest")
                    | :"dall-e-2")
                   | :"dall-e-3")
                | String.t(),
              prompt :: String.t(),
              opts :: [create_image_opt()]
            ) :: {:ok, ExOpenAI.Components.ImagesResponse.t() | reference()} | {:error, any()}
    )

    def create_image(model, prompt, opts \\ []) do
      url = "/images/generations"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [model: model, prompt: prompt]

      optional_body_params =
        Keyword.take(opts, [
          :background,
          :moderation,
          :n,
          :output_compression,
          :output_format,
          :partial_images,
          :quality,
          :response_format,
          :size,
          :stream,
          :style,
          :user
        ])

      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [
          :background,
          :moderation,
          :n,
          :output_compression,
          :output_format,
          :partial_images,
          :quality,
          :response_format,
          :size,
          :stream,
          :style,
          :user
        ]
        |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response =
        if Keyword.get(opts, :stream, false) do
          fn response ->
            ExOpenAI.Codegen.ResponseConverter.convert_response(
              response,
              %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/ImageGenStreamEvent"}
            )
          end
        else
          fn response ->
            ExOpenAI.Codegen.ResponseConverter.convert_response(
              response,
              %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/ImagesResponse"}
            )
          end
        end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Create image variation

    This endpoint is retired and no longer available. Use the image edits endpoint with a GPT Image model and a prompt to create a variation of an image. The request and response schemas below describe the legacy contract.

    ## Parameters

    * `image` - **required** - `binary() | {String.t(), binary()}`
      The image to use as the basis for the variation(s). Must be a valid PNG file, less than 4MB, and square.
      Format: `binary`

    ## Options

    * `model` - **optional** - `String.t() | :"dall-e-2" | String.t() | nil`
      The legacy model used by the retired image variations endpoint. This endpoint no longer accepts requests.
      Default: `"dall-e-2"`
      Example: `"dall-e-2"`

    * `n` - **optional** - `integer() | nil`
      The number of images to generate. Must be between 1 and 10.
      Default: `1`
      Constraints: minimum: 1, maximum: 10
      Example: `1`

    * `response_format` - **optional** - `:url | :b64_json | nil | String.t() | nil`
      The format in which the generated images are returned. Must be one of `url` or `b64_json`. URLs are only valid for 60 minutes after the image has been generated.
      Allowed values: `"url"`, `"b64_json"`
      Default: `"url"`
      Example: `"url"`

    * `size` - **optional** - `:"256x256" | :"512x512" | :"1024x1024" | nil | String.t() | nil`
      The size of the generated images. Must be one of `256x256`, `512x512`, or `1024x1024`.
      Allowed values: `"256x256"`, `"512x512"`, `"1024x1024"`
      Default: `"1024x1024"`
      Example: `"1024x1024"`

    * `user` - **optional** - `String.t()`
      A unique identifier representing your end-user, which can help OpenAI to monitor and detect abuse. [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      Example: `"user-1234"`
    """
    (
      @type create_image_variation_opt() ::
              (((({:model, (String.t() | :"dall-e-2" | String.t()) | nil} | {:n, integer() | nil})
                 | {:response_format, (((:url | :b64_json) | nil) | String.t()) | nil})
                | {:size, ((((:"256x256" | :"512x512") | :"1024x1024") | nil) | String.t()) | nil})
               | {:user, String.t()})
              | ExOpenAI.request_option()
      @spec create_image_variation(
              image :: binary() | {String.t(), binary()},
              opts :: [create_image_variation_opt()]
            ) :: {:ok, ExOpenAI.Components.ImagesResponse.t()} | {:error, any()}
    )

    def create_image_variation(image, opts \\ []) do
      url = "/images/variations"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [image: image]
      optional_body_params = Keyword.take(opts, [:model, :n, :response_format, :size, :user])
      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:model, :n, :response_format, :size, :user] |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/ImagesResponse"}
        )
      end

      body_params = ExOpenAI.Client.prepare_multipart(body_params, [:image], %{})

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"multipart/form-data",
        opts,
        convert_response
      )
    end
  )
end
