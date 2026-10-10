defmodule ExOpenAI.Components.CreateChatCompletionStreamResponse do
  use ExOpenAI.Jason

  @moduledoc """
  Represents a streamed chunk of a chat completion response returned
  by the model, based on the provided input.
  [Learn more](https://developers.openai.com/api/docs/guides/streaming-responses).


  ## Fields

  * `:choices` - **required** - `list(%{ required(:delta) => ExOpenAI.Components.ChatCompletionStreamResponseDelta.t(), optional(:finish_reason) => :stop | :length | :tool_calls | :content_filter | :function_call | nil, required(:index) => integer(), optional(:logprobs) => %{ required(:content) => list(ExOpenAI.Components.ChatCompletionTokenLogprob.t()) | nil, required(:refusal) => list(ExOpenAI.Components.ChatCompletionTokenLogprob.t()) | nil } | nil })`
    A list of chat completion choices. Can contain more than one elements if `n` is greater than 1. Can also be empty for the
  last chunk if you set `stream_options: {"include_usage": true}`.

  * `:created` - **required** - `integer()`
    The Unix timestamp (in seconds) of when the chat completion was created. Each chunk has the same timestamp.
    Format: `unixtime`

  * `:id` - **required** - `String.t()`
    A unique identifier for the chat completion. Each chunk has the same ID.

  * `:model` - **required** - `String.t()`
    The model to generate the completion.

  * `:moderation` - **optional** - `ExOpenAI.Components.ChatCompletionModeration.t() | nil`

  * `:obfuscation` - **optional** - `String.t()`
    An obfuscation string added to normalize the size of streamed chunks as a
  mitigation to certain side-channel attacks. The field is included by
  default and omitted when `stream_options.include_obfuscation` is `false`.

  * `:object` - **required** - `:"chat.completion.chunk"`
    The object type, which is always `chat.completion.chunk`.
    Allowed values: `"chat.completion.chunk"`

  * `:service_tier` - **optional** - `ExOpenAI.Components.ServiceTier.t()`

  * `:system_fingerprint` - **optional** - `String.t()`
    This fingerprint represents the backend configuration that the model runs with.
  Can be used in conjunction with the `seed` request parameter to understand when backend changes have been made that might impact determinism.

  * `:usage` - **optional** - `ExOpenAI.Components.CompletionUsage.t() | nil`
    An optional field that will only be present when you set
  `stream_options: {"include_usage": true}` in your request. When present, it
  contains a null value **except for the last chunk** which contains the
  token usage statistics for the entire request.

  **NOTE:** If the stream is interrupted or cancelled, you may not
  receive the final usage chunk which contains the total token usage for
  the request.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          choices:
            list(%{
              required(:delta) => ExOpenAI.Components.ChatCompletionStreamResponseDelta.t(),
              optional(:finish_reason) =>
                ((((:stop | :length) | :tool_calls) | :content_filter) | :function_call) | nil,
              required(:index) => integer(),
              optional(:logprobs) =>
                %{
                  required(:content) =>
                    list(ExOpenAI.Components.ChatCompletionTokenLogprob.t()) | nil,
                  required(:refusal) =>
                    list(ExOpenAI.Components.ChatCompletionTokenLogprob.t()) | nil
                }
                | nil
            }),
          created: integer(),
          id: String.t(),
          model: String.t(),
          moderation: (ExOpenAI.Components.ChatCompletionModeration.t() | nil) | nil,
          obfuscation: String.t() | nil,
          object: :"chat.completion.chunk",
          service_tier: ExOpenAI.Components.ServiceTier.t() | nil,
          system_fingerprint: String.t() | nil,
          usage: (ExOpenAI.Components.CompletionUsage.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:choices) =>
                list(%{
                  required(:delta) =>
                    ExOpenAI.Components.ChatCompletionStreamResponseDelta.input(),
                  optional(:finish_reason) =>
                    ((((((:stop | :length) | :tool_calls) | :content_filter) | :function_call)
                      | nil)
                     | String.t())
                    | nil,
                  required(:index) => integer(),
                  optional(:logprobs) =>
                    %{
                      required(:content) =>
                        list(ExOpenAI.Components.ChatCompletionTokenLogprob.input()) | nil,
                      required(:refusal) =>
                        list(ExOpenAI.Components.ChatCompletionTokenLogprob.input()) | nil
                    }
                    | nil
                }),
              required(:created) => integer(),
              required(:id) => String.t(),
              required(:model) => String.t(),
              optional(:moderation) => ExOpenAI.Components.ChatCompletionModeration.input() | nil,
              optional(:obfuscation) => String.t(),
              required(:object) => :"chat.completion.chunk" | String.t(),
              optional(:service_tier) => ExOpenAI.Components.ServiceTier.input(),
              optional(:system_fingerprint) => String.t(),
              optional(:usage) => ExOpenAI.Components.CompletionUsage.input() | nil
            }
  defstruct [
    :choices,
    :created,
    :id,
    :model,
    :moderation,
    :obfuscation,
    :object,
    :service_tier,
    :system_fingerprint,
    :usage
  ]
end
