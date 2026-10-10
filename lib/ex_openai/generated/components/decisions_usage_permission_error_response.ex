defmodule ExOpenAI.Components.DecisionsUsagePermissionErrorResponse do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema DecisionsUsagePermissionErrorResponse.

  ## Fields

  * `:error` - **required** - `ExOpenAI.Components.DecisionsUsageErrorDetails.t() | String.t()`
    Details about the permission error.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          error: ExOpenAI.Components.DecisionsUsageErrorDetails.t() | String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:error) =>
                ExOpenAI.Components.DecisionsUsageErrorDetails.input() | String.t()
            }
  defstruct [:error]
end
