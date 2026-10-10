defmodule ExOpenAI.Components.BetaUserMessageItemParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaUserMessageItemParam.

  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.Beta_AgentTagParam.t() | nil`

  * `:content` - **required** - `list( ExOpenAI.Components.BetaInputTextContentParam.t() | ExOpenAI.Components.BetaInputImageContentParamAutoParam.t() | ExOpenAI.Components.BetaInputFileContentParam.t() ) | String.t()`
    The message content, as an array of content parts.

  * `:id` - **optional** - `String.t() | nil`

  * `:role` - **required** - `:user`
    The message role. Always `user`.
    Allowed values: `"user"`
    Default: `"user"`

  * `:status` - **optional** - `String.t() | nil`

  * `:type` - **required** - `:message`
    The item type. Always `message`.
    Allowed values: `"message"`
    Default: `"message"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: (ExOpenAI.Components.Beta_AgentTagParam.t() | nil) | nil,
          content:
            list(
              (ExOpenAI.Components.BetaInputTextContentParam.t()
               | ExOpenAI.Components.BetaInputImageContentParamAutoParam.t())
              | ExOpenAI.Components.BetaInputFileContentParam.t()
            )
            | String.t(),
          id: (String.t() | nil) | nil,
          role: :user,
          status: (String.t() | nil) | nil,
          type: :message
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.Beta_AgentTagParam.input() | nil,
              required(:content) =>
                list(
                  (ExOpenAI.Components.BetaInputTextContentParam.input()
                   | ExOpenAI.Components.BetaInputImageContentParamAutoParam.input())
                  | ExOpenAI.Components.BetaInputFileContentParam.input()
                )
                | String.t(),
              optional(:id) => String.t() | nil,
              required(:role) => :user | String.t(),
              optional(:status) => String.t() | nil,
              required(:type) => :message | String.t()
            }
  defstruct [:agent, :content, :id, :role, :status, :type]
end
