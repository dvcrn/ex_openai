defmodule ExOpenAI.Components.ChatCompletionList do
  use ExOpenAI.Jason

  @moduledoc """
  An object representing a list of Chat Completions.


  ## Fields

  * `:data` - **required** - `list(ExOpenAI.Components.CreateChatCompletionResponse.t())`
    An array of chat completion objects.

  * `:first_id` - **required** - `String.t() | nil`
    The identifier of the first chat completion in the data array.

  * `:has_more` - **required** - `boolean()`
    Indicates whether there are more Chat Completions available.

  * `:last_id` - **required** - `String.t() | nil`
    The identifier of the last chat completion in the data array.

  * `:object` - **required** - `:list`
    The type of this object. It is always set to "list".
    Allowed values: `"list"`
    Default: `"list"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          data: list(ExOpenAI.Components.CreateChatCompletionResponse.t()),
          first_id: String.t() | nil,
          has_more: boolean(),
          last_id: String.t() | nil,
          object: :list
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:data) => list(ExOpenAI.Components.CreateChatCompletionResponse.input()),
              required(:first_id) => String.t() | nil,
              required(:has_more) => boolean(),
              required(:last_id) => String.t() | nil,
              required(:object) => :list | String.t()
            }
  defstruct [:data, :first_id, :has_more, :last_id, :object]
end
