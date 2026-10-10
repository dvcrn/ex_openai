defmodule ExOpenAI.Components.BetaMisalignmentErrorDetailsResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaMisalignmentErrorDetailsResource.

  ## Fields

  * `:detailed_explanation` - **optional** - `String.t()`
    The public explanation for this block.

  * `:error_type` - **optional** - `ExOpenAI.Components.Beta_MisalignmentErrorType.t()`
    An optional classification; clients must accept additional values.

  * `:review_target` - **optional** - `String.t() | nil`

  * `:steer` - **optional** - `ExOpenAI.Components.Beta_MisalignmentSteer.t()`
    An optional public continuation instruction.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          detailed_explanation: String.t() | nil,
          error_type: ExOpenAI.Components.Beta_MisalignmentErrorType.t() | nil,
          review_target: (String.t() | nil) | nil,
          steer: ExOpenAI.Components.Beta_MisalignmentSteer.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:detailed_explanation) => String.t(),
              optional(:error_type) => ExOpenAI.Components.Beta_MisalignmentErrorType.input(),
              optional(:review_target) => String.t() | nil,
              optional(:steer) => ExOpenAI.Components.Beta_MisalignmentSteer.input()
            }
  defstruct [:detailed_explanation, :error_type, :review_target, :steer]
end
