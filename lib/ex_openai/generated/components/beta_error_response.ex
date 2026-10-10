defmodule ExOpenAI.Components.BetaErrorResponse do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaErrorResponse.

  ## Fields

  * `:error` - **required** - `ExOpenAI.Components.BetaError.t()`
  """
  @type t() :: %{__struct__: __MODULE__, error: ExOpenAI.Components.BetaError.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:error) => ExOpenAI.Components.BetaError.input()}
  defstruct [:error]
end
