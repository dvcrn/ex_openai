defmodule ExOpenAI.Components.LiveInitialTextContentPartParam do
  use ExOpenAI.Jason

  @moduledoc """
  Assistant text supplied as conversation history when starting a Live session.

  ## Fields

  * `:text` - **required** - `String.t()`
    The message text to include in the Live session’s initial conversation history.

  * `:type` - **optional** - `:text`
    The text content type. Always `text`.
    Allowed values: `"text"`
    Default: `"text"`
  """
  @type t() :: %{__struct__: __MODULE__, text: String.t(), type: :text | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:text) => String.t(), optional(:type) => :text | String.t()}
  defstruct [:text, :type]
end
