defmodule ExOpenAI.Components.DecisionsUsageResult do
  use ExOpenAI.Jason

  @moduledoc """
  The aggregated Decisions API usage details of the specific time bucket.

  ## Fields

  * `:api_key_id` - **optional** - `String.t() | nil`

  * `:api_source` - **optional** - `ExOpenAI.Components.DecisionsUsageApiSource.t() | nil`

  * `:batch` - **optional** - `boolean() | nil`

  * `:input_audio_tokens` - **optional** - `integer() | nil`

  * `:input_cache_write_12h_tokens` - **optional** - `integer() | nil`

  * `:input_cache_write_tokens` - **optional** - `integer() | nil`

  * `:input_cached_audio_tokens` - **optional** - `integer() | nil`

  * `:input_cached_image_tokens` - **optional** - `integer() | nil`

  * `:input_cached_text_tokens` - **optional** - `integer() | nil`

  * `:input_cached_tokens` - **optional** - `integer() | nil`

  * `:input_image_tokens` - **optional** - `integer() | nil`

  * `:input_text_tokens` - **optional** - `integer() | nil`

  * `:input_tokens` - **required** - `integer()`
    The aggregated number of input tokens used, including cached and cache-write tokens. This includes text, audio, and image tokens. For customers subscribed to Scale Tier, this includes Scale Tier tokens.

  * `:input_uncached_tokens` - **optional** - `integer() | nil`

  * `:model` - **optional** - `String.t() | nil`

  * `:num_model_requests` - **required** - `integer()`
    The count of requests made to the model.

  * `:object` - **required** - `:"organization.usage.decisions.result"`
    Allowed values: `"organization.usage.decisions.result"`
    Default: `"organization.usage.decisions.result"`

  * `:output_audio_tokens` - **optional** - `integer() | nil`

  * `:output_image_tokens` - **optional** - `integer() | nil`

  * `:output_text_tokens` - **optional** - `integer() | nil`

  * `:output_tokens` - **required** - `integer()`
    The aggregated number of output tokens used across text, audio, and image outputs. For customers subscribed to Scale Tier, this includes Scale Tier tokens.

  * `:project_id` - **optional** - `String.t() | nil`

  * `:service_tier` - **optional** - `String.t() | nil`

  * `:user_id` - **optional** - `String.t() | nil`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          api_key_id: (String.t() | nil) | nil,
          api_source: (ExOpenAI.Components.DecisionsUsageApiSource.t() | nil) | nil,
          batch: (boolean() | nil) | nil,
          input_audio_tokens: (integer() | nil) | nil,
          input_cache_write_12h_tokens: (integer() | nil) | nil,
          input_cache_write_tokens: (integer() | nil) | nil,
          input_cached_audio_tokens: (integer() | nil) | nil,
          input_cached_image_tokens: (integer() | nil) | nil,
          input_cached_text_tokens: (integer() | nil) | nil,
          input_cached_tokens: (integer() | nil) | nil,
          input_image_tokens: (integer() | nil) | nil,
          input_text_tokens: (integer() | nil) | nil,
          input_tokens: integer(),
          input_uncached_tokens: (integer() | nil) | nil,
          model: (String.t() | nil) | nil,
          num_model_requests: integer(),
          object: :"organization.usage.decisions.result",
          output_audio_tokens: (integer() | nil) | nil,
          output_image_tokens: (integer() | nil) | nil,
          output_text_tokens: (integer() | nil) | nil,
          output_tokens: integer(),
          project_id: (String.t() | nil) | nil,
          service_tier: (String.t() | nil) | nil,
          user_id: (String.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:api_key_id) => String.t() | nil,
              optional(:api_source) => ExOpenAI.Components.DecisionsUsageApiSource.input() | nil,
              optional(:batch) => boolean() | nil,
              optional(:input_audio_tokens) => integer() | nil,
              optional(:input_cache_write_12h_tokens) => integer() | nil,
              optional(:input_cache_write_tokens) => integer() | nil,
              optional(:input_cached_audio_tokens) => integer() | nil,
              optional(:input_cached_image_tokens) => integer() | nil,
              optional(:input_cached_text_tokens) => integer() | nil,
              optional(:input_cached_tokens) => integer() | nil,
              optional(:input_image_tokens) => integer() | nil,
              optional(:input_text_tokens) => integer() | nil,
              required(:input_tokens) => integer(),
              optional(:input_uncached_tokens) => integer() | nil,
              optional(:model) => String.t() | nil,
              required(:num_model_requests) => integer(),
              required(:object) => :"organization.usage.decisions.result" | String.t(),
              optional(:output_audio_tokens) => integer() | nil,
              optional(:output_image_tokens) => integer() | nil,
              optional(:output_text_tokens) => integer() | nil,
              required(:output_tokens) => integer(),
              optional(:project_id) => String.t() | nil,
              optional(:service_tier) => String.t() | nil,
              optional(:user_id) => String.t() | nil
            }
  defstruct [
    :api_key_id,
    :api_source,
    :batch,
    :input_audio_tokens,
    :input_cache_write_12h_tokens,
    :input_cache_write_tokens,
    :input_cached_audio_tokens,
    :input_cached_image_tokens,
    :input_cached_text_tokens,
    :input_cached_tokens,
    :input_image_tokens,
    :input_text_tokens,
    :input_tokens,
    :input_uncached_tokens,
    :model,
    :num_model_requests,
    :object,
    :output_audio_tokens,
    :output_image_tokens,
    :output_text_tokens,
    :output_tokens,
    :project_id,
    :service_tier,
    :user_id
  ]
end
