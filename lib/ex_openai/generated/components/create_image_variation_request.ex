defmodule ExOpenAI.Components.CreateImageVariationRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Legacy request for the retired image variations endpoint.

  ## Fields

  * `:image` - **required** - `binary()`
    The image to use as the basis for the variation(s). Must be a valid PNG file, less than 4MB, and square.
    Format: `binary`

  * `:model` - **optional** - `String.t() | :"dall-e-2" | nil`
    The legacy model used by the retired image variations endpoint. This endpoint no longer accepts requests.
    Default: `"dall-e-2"`

  * `:n` - **optional** - `integer() | nil`
    The number of images to generate. Must be between 1 and 10.
    Default: `1`
    Constraints: minimum: 1, maximum: 10

  * `:response_format` - **optional** - `:url | :b64_json | nil`
    The format in which the generated images are returned. Must be one of `url` or `b64_json`. URLs are only valid for 60 minutes after the image has been generated.
    Allowed values: `"url"`, `"b64_json"`
    Default: `"url"`

  * `:size` - **optional** - `:"256x256" | :"512x512" | :"1024x1024" | nil`
    The size of the generated images. Must be one of `256x256`, `512x512`, or `1024x1024`.
    Allowed values: `"256x256"`, `"512x512"`, `"1024x1024"`
    Default: `"1024x1024"`

  * `:user` - **optional** - `String.t()`
    A unique identifier representing your end-user, which can help OpenAI to monitor and detect abuse. [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
  """
  @type t() :: %{
          __struct__: __MODULE__,
          image: binary(),
          model: ((String.t() | :"dall-e-2") | nil) | nil,
          n: integer() | nil,
          response_format: (:url | :b64_json) | nil,
          size: ((:"256x256" | :"512x512") | :"1024x1024") | nil,
          user: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:image) => binary() | {String.t(), binary()},
              optional(:model) => (String.t() | :"dall-e-2" | String.t()) | nil,
              optional(:n) => integer() | nil,
              optional(:response_format) => (((:url | :b64_json) | nil) | String.t()) | nil,
              optional(:size) =>
                ((((:"256x256" | :"512x512") | :"1024x1024") | nil) | String.t()) | nil,
              optional(:user) => String.t()
            }
  defstruct [:image, :model, :n, :response_format, :size, :user]
end
