defmodule ExOpenAI.Components.DecisionsUsageErrorResponse do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema DecisionsUsageErrorResponse.

  ## Fields

  * `:error` - **required** - `ExOpenAI.Components.DecisionsUsageErrorDetails.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          error: ExOpenAI.Components.DecisionsUsageErrorDetails.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:error) => ExOpenAI.Components.DecisionsUsageErrorDetails.input()}
  defstruct [:error]
end
