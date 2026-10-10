defmodule ExOpenAI.Components.TextFormatResourceJsonSchema do
  use ExOpenAI.Jason

  @moduledoc """
  Constrains generated text to a JSON Schema.

  ## Fields

  * `:schema` - **required** - `map()`
    The JSON Schema that generated text must match.

  * `:type` - **required** - `:json_schema`
    The type of the object. Always `json_schema`.
    Allowed values: `"json_schema"`
    Default: `"json_schema"`
  """
  @type t() :: %{__struct__: __MODULE__, schema: map(), type: :json_schema}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:schema) => map(), required(:type) => :json_schema | String.t()}
  defstruct [:schema, :type]
end
