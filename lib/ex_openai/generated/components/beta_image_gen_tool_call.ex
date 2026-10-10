defmodule ExOpenAI.Components.BetaImageGenToolCall do
  use ExOpenAI.Jason

  @moduledoc """
  An image generation request made by the model.

  ## Fields

  * `:action` - **optional** - `ExOpenAI.Components.BetaImageGenActionEnum.t() | nil`

  * `:agent` - **optional** - `ExOpenAI.Components.BetaAgentTag.t() | nil`

  * `:background` - **optional** - `ExOpenAI.Components.BetaImageBackground.t() | nil`

  * `:id` - **required** - `String.t()`
    The unique ID of the image generation call.

  * `:output_format` - **optional** - `ExOpenAI.Components.BetaImageOutputFormat.t() | nil`

  * `:quality` - **optional** - `:low | :medium | :high | :xhigh | :max | :auto | nil`

  * `:result` - **required** - `String.t() | nil`

  * `:revised_prompt` - **optional** - `String.t() | nil`

  * `:size` - **optional** - `String.t() | :"1024x1024" | :"1024x1536" | :"1536x1024" | nil`

  * `:status` - **required** - `:in_progress | :completed | :generating | :failed`
    The status of the image generation call.
    Allowed values: `"in_progress"`, `"completed"`, `"generating"`, `"failed"`

  * `:type` - **required** - `:image_generation_call`
    The type of the image generation call. Always `image_generation_call`.
    Allowed values: `"image_generation_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          action: (ExOpenAI.Components.BetaImageGenActionEnum.t() | nil) | nil,
          agent: (ExOpenAI.Components.BetaAgentTag.t() | nil) | nil,
          background: (ExOpenAI.Components.BetaImageBackground.t() | nil) | nil,
          id: String.t(),
          output_format: (ExOpenAI.Components.BetaImageOutputFormat.t() | nil) | nil,
          quality: ((((((:low | :medium) | :high) | :xhigh) | :max) | :auto) | nil) | nil,
          result: String.t() | nil,
          revised_prompt: (String.t() | nil) | nil,
          size: ((String.t() | (:"1024x1024" | :"1024x1536") | :"1536x1024") | nil) | nil,
          status: ((:in_progress | :completed) | :generating) | :failed,
          type: :image_generation_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:action) => ExOpenAI.Components.BetaImageGenActionEnum.input() | nil,
              optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
              optional(:background) => ExOpenAI.Components.BetaImageBackground.input() | nil,
              required(:id) => String.t(),
              optional(:output_format) => ExOpenAI.Components.BetaImageOutputFormat.input() | nil,
              optional(:quality) =>
                ((((((:low | :medium) | :high) | :xhigh) | :max) | :auto) | String.t()) | nil,
              required(:result) => String.t() | nil,
              optional(:revised_prompt) => String.t() | nil,
              optional(:size) =>
                (String.t() | ((:"1024x1024" | :"1024x1536") | :"1536x1024") | String.t()) | nil,
              required(:status) =>
                (((:in_progress | :completed) | :generating) | :failed) | String.t(),
              required(:type) => :image_generation_call | String.t()
            }
  defstruct [
    :action,
    :agent,
    :background,
    :id,
    :output_format,
    :quality,
    :result,
    :revised_prompt,
    :size,
    :status,
    :type
  ]
end
