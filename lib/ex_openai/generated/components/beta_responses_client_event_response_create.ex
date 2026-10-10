defmodule ExOpenAI.Components.BetaResponsesClientEventResponseCreate do
  use ExOpenAI.Jason

  @moduledoc """
  Client event for creating a response over a persistent WebSocket connection.
  This payload uses the same top-level fields as `POST /v1/responses`, plus
  WebSocket-only envelope metadata.

  Notes:
  - `stream` is implicit over WebSocket and should not be sent.
  - `background` is not supported over WebSocket.
  - `stream_id` is WebSocket-only and is not part of `POST /v1/responses`.


  ## Fields

  * `:access_programs` - **optional** - `ExOpenAI.Components.BetaAccessProgramsParam.t()`

  * `:background` - **optional** - `boolean() | nil`

  * `:context_management` - **optional** - `list(ExOpenAI.Components.BetaContextManagementParam.t()) | nil`

  * `:conversation` - **optional** - `ExOpenAI.Components.BetaConversationParam.t() | nil`

  * `:include` - **optional** - `list(ExOpenAI.Components.BetaIncludeEnum.t()) | nil`

  * `:input` - **optional** - `ExOpenAI.Components.BetaInputParam.t()`

  * `:instructions` - **optional** - `String.t() | nil`

  * `:max_output_tokens` - **optional** - `integer() | nil`

  * `:max_tool_calls` - **optional** - `integer() | nil`

  * `:metadata` - **optional** - `ExOpenAI.Components.BetaMetadata.t()`

  * `:model` - **optional** - `ExOpenAI.Components.BetaModelIdsResponses.t()`
    Model ID used to generate the response, like `gpt-6-astra`. OpenAI
  offers a wide range of models with different capabilities, performance
  characteristics, and price points. Refer to the [model guide](https://developers.openai.com/api/docs/models)
  to browse and compare available models.

  * `:moderation` - **optional** - `ExOpenAI.Components.BetaModerationParam.t() | nil`

  * `:multi_agent` - **optional** - `ExOpenAI.Components.BetaMultiAgentParam.t() | nil`

  * `:parallel_tool_calls` - **optional** - `boolean() | nil`

  * `:previous_response_id` - **optional** - `String.t() | nil`

  * `:prompt` - **optional** - `ExOpenAI.Components.BetaPrompt.t()`

  * `:prompt_cache_key` - **optional** - `String.t() | nil`

  * `:prompt_cache_options` - **optional** - `ExOpenAI.Components.BetaResponsePromptCacheOptionsParam.t()`

  * `:prompt_cache_retention` - **optional** - `:in_memory | :"24h" | nil`

  * `:reasoning` - **optional** - `ExOpenAI.Components.BetaReasoning.t() | nil`

  * `:safety_identifier` - **optional** - `String.t() | nil`

  * `:service_tier` - **optional** - `ExOpenAI.Components.BetaServiceTierResponses.t()`

  * `:store` - **optional** - `boolean() | nil`

  * `:stream` - **optional** - `boolean() | nil`

  * `:stream_id` - **optional** - `String.t()`
    The WebSocket lane for this response. Requests with the same
  `stream_id` are processed FIFO, and events for the response echo the
  same `stream_id`.

  `stream_id` controls routing; `previous_response_id` controls
  conversation lineage, so a new lane can fork from a response created
  on another lane.
    Constraints: minLength: 1, maxLength: 256, pattern: "^[A-Za-z0-9_.-]+$"

  * `:stream_options` - **optional** - `ExOpenAI.Components.BetaResponseStreamOptions.t()`

  * `:temperature` - **optional** - `number() | nil`

  * `:text` - **optional** - `ExOpenAI.Components.BetaResponseTextParam.t()`

  * `:tool_choice` - **optional** - `ExOpenAI.Components.BetaToolChoiceParam.t()`

  * `:tools` - **optional** - `ExOpenAI.Components.BetaToolsArray.t()`

  * `:top_logprobs` - **optional** - `integer()`
    An integer between 0 and 20 specifying the maximum number of most likely
  tokens to return at each token position, each with an associated log
  probability. In some cases, the number of returned tokens may be fewer than
  requested.
    Constraints: minimum: 0, maximum: 20

  * `:top_p` - **optional** - `number() | nil`

  * `:truncation` - **optional** - `:auto | :disabled | nil`

  * `:type` - **required** - `:"response.create"`
    The type of the client event. Always `response.create`.
    Allowed values: `"response.create"`

  * `:user` - **optional** - `String.t() | nil`
    This field is being replaced by `safety_identifier` and `prompt_cache_key`. Use `prompt_cache_key` instead to maintain caching optimizations.
  A stable identifier for your end-users.
  Used to boost cache hit rates by better bucketing similar requests and  to help OpenAI detect and prevent abuse. [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
  """
  @type t() :: %{
          __struct__: __MODULE__,
          access_programs: ExOpenAI.Components.BetaAccessProgramsParam.t() | nil,
          background: (boolean() | nil) | nil,
          context_management:
            (list(ExOpenAI.Components.BetaContextManagementParam.t()) | nil) | nil,
          conversation: (ExOpenAI.Components.BetaConversationParam.t() | nil) | nil,
          include: (list(ExOpenAI.Components.BetaIncludeEnum.t()) | nil) | nil,
          input: ExOpenAI.Components.BetaInputParam.t() | nil,
          instructions: (String.t() | nil) | nil,
          max_output_tokens: (integer() | nil) | nil,
          max_tool_calls: (integer() | nil) | nil,
          metadata: ExOpenAI.Components.BetaMetadata.t() | nil,
          model: ExOpenAI.Components.BetaModelIdsResponses.t() | nil,
          moderation: (ExOpenAI.Components.BetaModerationParam.t() | nil) | nil,
          multi_agent: (ExOpenAI.Components.BetaMultiAgentParam.t() | nil) | nil,
          parallel_tool_calls: (boolean() | nil) | nil,
          previous_response_id: (String.t() | nil) | nil,
          prompt: ExOpenAI.Components.BetaPrompt.t() | nil,
          prompt_cache_key: (String.t() | nil) | nil,
          prompt_cache_options: ExOpenAI.Components.BetaResponsePromptCacheOptionsParam.t() | nil,
          prompt_cache_retention: ((:in_memory | :"24h") | nil) | nil,
          reasoning: (ExOpenAI.Components.BetaReasoning.t() | nil) | nil,
          safety_identifier: (String.t() | nil) | nil,
          service_tier: ExOpenAI.Components.BetaServiceTierResponses.t() | nil,
          store: (boolean() | nil) | nil,
          stream: (boolean() | nil) | nil,
          stream_id: String.t() | nil,
          stream_options: ExOpenAI.Components.BetaResponseStreamOptions.t() | nil,
          temperature: (number() | nil) | nil,
          text: ExOpenAI.Components.BetaResponseTextParam.t() | nil,
          tool_choice: ExOpenAI.Components.BetaToolChoiceParam.t() | nil,
          tools: ExOpenAI.Components.BetaToolsArray.t() | nil,
          top_logprobs: integer() | nil,
          top_p: (number() | nil) | nil,
          truncation: ((:auto | :disabled) | nil) | nil,
          type: :"response.create",
          user: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:access_programs) => ExOpenAI.Components.BetaAccessProgramsParam.input(),
              optional(:background) => boolean() | nil,
              optional(:context_management) =>
                list(ExOpenAI.Components.BetaContextManagementParam.input()) | nil,
              optional(:conversation) => ExOpenAI.Components.BetaConversationParam.input() | nil,
              optional(:include) => list(ExOpenAI.Components.BetaIncludeEnum.input()) | nil,
              optional(:input) => ExOpenAI.Components.BetaInputParam.input(),
              optional(:instructions) => String.t() | nil,
              optional(:max_output_tokens) => integer() | nil,
              optional(:max_tool_calls) => integer() | nil,
              optional(:metadata) => ExOpenAI.Components.BetaMetadata.input(),
              optional(:model) => ExOpenAI.Components.BetaModelIdsResponses.input(),
              optional(:moderation) => ExOpenAI.Components.BetaModerationParam.input() | nil,
              optional(:multi_agent) => ExOpenAI.Components.BetaMultiAgentParam.input() | nil,
              optional(:parallel_tool_calls) => boolean() | nil,
              optional(:previous_response_id) => String.t() | nil,
              optional(:prompt) => ExOpenAI.Components.BetaPrompt.input(),
              optional(:prompt_cache_key) => String.t() | nil,
              optional(:prompt_cache_options) =>
                ExOpenAI.Components.BetaResponsePromptCacheOptionsParam.input(),
              optional(:prompt_cache_retention) => ((:in_memory | :"24h") | String.t()) | nil,
              optional(:reasoning) => ExOpenAI.Components.BetaReasoning.input() | nil,
              optional(:safety_identifier) => String.t() | nil,
              optional(:service_tier) => ExOpenAI.Components.BetaServiceTierResponses.input(),
              optional(:store) => boolean() | nil,
              optional(:stream) => boolean() | nil,
              optional(:stream_id) => String.t(),
              optional(:stream_options) => ExOpenAI.Components.BetaResponseStreamOptions.input(),
              optional(:temperature) => number() | nil,
              optional(:text) => ExOpenAI.Components.BetaResponseTextParam.input(),
              optional(:tool_choice) => ExOpenAI.Components.BetaToolChoiceParam.input(),
              optional(:tools) => ExOpenAI.Components.BetaToolsArray.input(),
              optional(:top_logprobs) => integer(),
              optional(:top_p) => number() | nil,
              optional(:truncation) => ((:auto | :disabled) | String.t()) | nil,
              required(:type) => :"response.create" | String.t(),
              optional(:user) => String.t() | nil
            }
  defstruct [
    :access_programs,
    :background,
    :context_management,
    :conversation,
    :include,
    :input,
    :instructions,
    :max_output_tokens,
    :max_tool_calls,
    :metadata,
    :model,
    :moderation,
    :multi_agent,
    :parallel_tool_calls,
    :previous_response_id,
    :prompt,
    :prompt_cache_key,
    :prompt_cache_options,
    :prompt_cache_retention,
    :reasoning,
    :safety_identifier,
    :service_tier,
    :store,
    :stream,
    :stream_id,
    :stream_options,
    :temperature,
    :text,
    :tool_choice,
    :tools,
    :top_logprobs,
    :top_p,
    :truncation,
    :type,
    :user
  ]
end
