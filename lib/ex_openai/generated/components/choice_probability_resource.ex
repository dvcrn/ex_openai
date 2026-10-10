defmodule ExOpenAI.Components.ChoiceProbabilityResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ChoiceProbabilityResource.

  ## Fields

  * `:probability` - **required** - `number()`

  * `:value` - **required** - `ExOpenAI.Components.ChoiceValueResource.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          probability: number(),
          value: ExOpenAI.Components.ChoiceValueResource.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:probability) => number(),
              required(:value) => ExOpenAI.Components.ChoiceValueResource.input()
            }
  defstruct [:probability, :value]
end
