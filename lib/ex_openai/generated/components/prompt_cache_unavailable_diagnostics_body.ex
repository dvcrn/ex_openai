defmodule ExOpenAI.Components.PromptCacheUnavailableDiagnosticsBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema PromptCacheUnavailableDiagnosticsBody.

  ## Fields

  * `:type` - **required** - `:unavailable`
    Allowed values: `"unavailable"`
    Default: `"unavailable"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :unavailable}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :unavailable | String.t()}
  defstruct [:type]
end
