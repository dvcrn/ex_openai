defmodule ExOpenAI.Components.BetaModelResponseProperties do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaModelResponseProperties.

  ## Fields

  * `:metadata` - **optional** - `ExOpenAI.Components.BetaMetadata.t()`

  * `:prompt_cache_key` - **optional** - `String.t() | nil`

  * `:prompt_cache_retention` - **optional** - `:in_memory | :"24h" | nil`

  * `:safety_identifier` - **optional** - `String.t() | nil`

  * `:temperature` - **optional** - `number() | nil`

  * `:top_logprobs` - **optional** - `integer() | nil`

  * `:top_p` - **optional** - `number() | nil`

  * `:user` - **optional** - `String.t() | nil`
    This field is being replaced by `safety_identifier` and `prompt_cache_key`. Use `prompt_cache_key` instead to maintain caching optimizations.
  A stable identifier for your end-users.
  Used to boost cache hit rates by better bucketing similar requests and  to help OpenAI detect and prevent abuse. [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
  """
  @type t() :: %{
          __struct__: __MODULE__,
          metadata: ExOpenAI.Components.BetaMetadata.t() | nil,
          prompt_cache_key: (String.t() | nil) | nil,
          prompt_cache_retention: ((:in_memory | :"24h") | nil) | nil,
          safety_identifier: (String.t() | nil) | nil,
          temperature: (number() | nil) | nil,
          top_logprobs: (integer() | nil) | nil,
          top_p: (number() | nil) | nil,
          user: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:metadata) => ExOpenAI.Components.BetaMetadata.input(),
              optional(:prompt_cache_key) => String.t() | nil,
              optional(:prompt_cache_retention) => ((:in_memory | :"24h") | String.t()) | nil,
              optional(:safety_identifier) => String.t() | nil,
              optional(:temperature) => number() | nil,
              optional(:top_logprobs) => integer() | nil,
              optional(:top_p) => number() | nil,
              optional(:user) => String.t() | nil
            }
  defstruct [
    :metadata,
    :prompt_cache_key,
    :prompt_cache_retention,
    :safety_identifier,
    :temperature,
    :top_logprobs,
    :top_p,
    :user
  ]
end
