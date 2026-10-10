defmodule ExOpenAI.Components.BetaResponseProperties do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaResponseProperties.

  ## Fields

  * `:background` - **optional** - `boolean() | nil`

  * `:max_tool_calls` - **optional** - `integer() | nil`

  * `:model` - **optional** - `ExOpenAI.Components.BetaModelIdsResponses.t()`
    Model ID used to generate the response, like `gpt-6-astra`. OpenAI
  offers a wide range of models with different capabilities, performance
  characteristics, and price points. Refer to the [model guide](https://developers.openai.com/api/docs/models)
  to browse and compare available models.

  * `:previous_response_id` - **optional** - `String.t() | nil`

  * `:prompt` - **optional** - `ExOpenAI.Components.BetaPrompt.t()`

  * `:text` - **optional** - `ExOpenAI.Components.BetaResponseTextParam.t()`

  * `:tool_choice` - **optional** - `ExOpenAI.Components.BetaToolChoiceParam.t()`

  * `:tools` - **optional** - `ExOpenAI.Components.BetaToolsArray.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          background: (boolean() | nil) | nil,
          max_tool_calls: (integer() | nil) | nil,
          model: ExOpenAI.Components.BetaModelIdsResponses.t() | nil,
          previous_response_id: (String.t() | nil) | nil,
          prompt: ExOpenAI.Components.BetaPrompt.t() | nil,
          text: ExOpenAI.Components.BetaResponseTextParam.t() | nil,
          tool_choice: ExOpenAI.Components.BetaToolChoiceParam.t() | nil,
          tools: ExOpenAI.Components.BetaToolsArray.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:background) => boolean() | nil,
              optional(:max_tool_calls) => integer() | nil,
              optional(:model) => ExOpenAI.Components.BetaModelIdsResponses.input(),
              optional(:previous_response_id) => String.t() | nil,
              optional(:prompt) => ExOpenAI.Components.BetaPrompt.input(),
              optional(:text) => ExOpenAI.Components.BetaResponseTextParam.input(),
              optional(:tool_choice) => ExOpenAI.Components.BetaToolChoiceParam.input(),
              optional(:tools) => ExOpenAI.Components.BetaToolsArray.input()
            }
  defstruct [
    :background,
    :max_tool_calls,
    :model,
    :previous_response_id,
    :prompt,
    :text,
    :tool_choice,
    :tools
  ]
end
