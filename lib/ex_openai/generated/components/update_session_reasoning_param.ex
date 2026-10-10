defmodule ExOpenAI.Components.UpdateSessionReasoningParam do
  use ExOpenAI.Jason

  @moduledoc """
  Reasoning effort for subsequent turns. The reasoning summary stays unchanged.

  ## Fields

  * `:effort` - **optional** - `ExOpenAI.Components.ReasoningEffortParam.t() | nil`
    Omit to keep the current effort. Null selects the model's default effort.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          effort: (ExOpenAI.Components.ReasoningEffortParam.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{optional(:effort) => ExOpenAI.Components.ReasoningEffortParam.input() | nil}
  defstruct [:effort]
end
