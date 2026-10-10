defmodule ExOpenAI.Components.PromptCacheComparisonResponseNotFoundDiagnosticsBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema PromptCacheComparisonResponseNotFoundDiagnosticsBody.

  ## Fields

  * `:type` - **required** - `:comparison_response_not_found`
    Allowed values: `"comparison_response_not_found"`
    Default: `"comparison_response_not_found"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :comparison_response_not_found}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :comparison_response_not_found | String.t()}
  defstruct [:type]
end
