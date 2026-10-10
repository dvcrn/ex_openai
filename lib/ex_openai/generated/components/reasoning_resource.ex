defmodule ExOpenAI.Components.ReasoningResource do
  use ExOpenAI.Jason

  @moduledoc """
  The reasoning configuration used by an agent.

  ## Fields

  * `:effort` - **required** - `ExOpenAI.Components.ReasoningEffortResource.t() | nil`
    The requested reasoning effort, or `null` when the model selects its own default.

  * `:summary` - **required** - `ExOpenAI.Components.ReasoningSummaryResource.t() | nil`
    The requested reasoning summary format, or `null` when summaries are disabled.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          effort: ExOpenAI.Components.ReasoningEffortResource.t() | nil,
          summary: ExOpenAI.Components.ReasoningSummaryResource.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:effort) => ExOpenAI.Components.ReasoningEffortResource.input() | nil,
              required(:summary) => ExOpenAI.Components.ReasoningSummaryResource.input() | nil
            }
  defstruct [:effort, :summary]
end
