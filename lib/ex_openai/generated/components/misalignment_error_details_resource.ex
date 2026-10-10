defmodule ExOpenAI.Components.MisalignmentErrorDetailsResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema MisalignmentErrorDetailsResource.

  ## Fields

  * `:detailed_explanation` - **optional** - `String.t()`
    The public explanation for this block.

  * `:error_type` - **optional** - `:"Elixir.ExOpenAI.Components._MisalignmentErrorType".t()`
    An optional classification; clients must accept additional values.

  * `:review_target` - **optional** - `String.t() | nil`

  * `:steer` - **optional** - `:"Elixir.ExOpenAI.Components._MisalignmentSteer".t()`
    An optional public continuation instruction.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          detailed_explanation: String.t() | nil,
          error_type: :"Elixir.ExOpenAI.Components._MisalignmentErrorType".t() | nil,
          review_target: (String.t() | nil) | nil,
          steer: :"Elixir.ExOpenAI.Components._MisalignmentSteer".t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:detailed_explanation) => String.t(),
              optional(:error_type) =>
                :"Elixir.ExOpenAI.Components._MisalignmentErrorType".input(),
              optional(:review_target) => String.t() | nil,
              optional(:steer) => :"Elixir.ExOpenAI.Components._MisalignmentSteer".input()
            }
  defstruct [:detailed_explanation, :error_type, :review_target, :steer]
end
