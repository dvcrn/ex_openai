defmodule ExOpenAI.Components.UserMessageItemParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema UserMessageItemParam.

  ## Fields

  * `:content` - **required** - `list( ExOpenAI.Components.InputTextContentParam.t() | ExOpenAI.Components.InputImageContentParamAutoParam.t() | ExOpenAI.Components.InputFileContentParam.t() ) | String.t()`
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
          content:
            list(
              (ExOpenAI.Components.InputTextContentParam.t()
               | ExOpenAI.Components.InputImageContentParamAutoParam.t())
              | ExOpenAI.Components.InputFileContentParam.t()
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
              required(:content) =>
                list(
                  (ExOpenAI.Components.InputTextContentParam.input()
                   | ExOpenAI.Components.InputImageContentParamAutoParam.input())
                  | ExOpenAI.Components.InputFileContentParam.input()
                )
                | String.t(),
              optional(:id) => String.t() | nil,
              required(:role) => :user | String.t(),
              optional(:status) => String.t() | nil,
              required(:type) => :message | String.t()
            }
  defstruct [:content, :id, :role, :status, :type]
end
