defmodule ExOpenAI.Components.SummaryTextResource do
  use ExOpenAI.Jason

  @moduledoc """
  A reasoning summary content part.

  ## Fields

  * `:text` - **required** - `String.t()`
    The reasoning summary text.
    Constraints: minLength: 0

  * `:type` - **required** - `:summary_text`
    The content type. Always `summary_text`.
    Allowed values: `"summary_text"`
    Default: `"summary_text"`
  """
  @type t() :: %{__struct__: __MODULE__, text: String.t(), type: :summary_text}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:text) => String.t(), required(:type) => :summary_text | String.t()}
  defstruct [:text, :type]
end
