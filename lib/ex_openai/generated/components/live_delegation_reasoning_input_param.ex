defmodule ExOpenAI.Components.LiveDelegationReasoningInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  Reasoning options for Responses requests made on behalf of the Live session.

  ## Fields

  * `:effort` - **optional** - `ExOpenAI.Components.LiveReasoningEffort.t() | nil`

  * `:summary` - **optional** - `ExOpenAI.Components.LiveReasoningSummary.t() | nil`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          effort: (ExOpenAI.Components.LiveReasoningEffort.t() | nil) | nil,
          summary: (ExOpenAI.Components.LiveReasoningSummary.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:effort) => ExOpenAI.Components.LiveReasoningEffort.input() | nil,
              optional(:summary) => ExOpenAI.Components.LiveReasoningSummary.input() | nil
            }
  defstruct [:effort, :summary]
end
