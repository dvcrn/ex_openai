defmodule ExOpenAI.Components.ScoreProbabilityResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ScoreProbabilityResource.

  ## Fields

  * `:label` - **required** - `String.t()`
    Constraints: minLength: 0

  * `:probability` - **required** - `number()`

  * `:value` - **required** - `integer()`
    Format: `int64`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          label: String.t(),
          probability: number(),
          value: integer()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:label) => String.t(),
              required(:probability) => number(),
              required(:value) => integer()
            }
  defstruct [:label, :probability, :value]
end
