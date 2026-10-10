defmodule ExOpenAI.Components.ReasoningParam do
  use ExOpenAI.Jason

  @moduledoc """
  Reasoning configuration for the agent.

  ## Fields

  * `:effort` - **optional** - `ExOpenAI.Components.ReasoningEffortParam.t() | nil`
    The amount of reasoning effort the model should use. Omission lets the model select it.

  * `:summary` - **optional** - `ExOpenAI.Components.ReasoningSummaryParam.t() | nil`
    Controls whether the response includes a reasoning summary.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          effort: (ExOpenAI.Components.ReasoningEffortParam.t() | nil) | nil,
          summary: (ExOpenAI.Components.ReasoningSummaryParam.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:effort) => ExOpenAI.Components.ReasoningEffortParam.input() | nil,
              optional(:summary) => ExOpenAI.Components.ReasoningSummaryParam.input() | nil
            }
  defstruct [:effort, :summary]
end
