defmodule ExOpenAI.Components.UpdateSessionAgentParam do
  use ExOpenAI.Jason

  @moduledoc """
  Model settings that can change after session creation.

  ## Fields

  * `:model` - **optional** - `String.t()`
    The model for subsequent turns. Omit to keep the current model.
    Constraints: minLength: 0, maxLength: 1048576

  * `:reasoning` - **optional** - `ExOpenAI.Components.UpdateSessionReasoningParam.t()`
    Reasoning settings to update. Omit to keep the current effort.

  * `:service_tier` - **optional** - `ExOpenAI.Components.ServiceTierParam.t() | nil`
    Omit to keep the current tier. Null resets it to auto.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          model: String.t() | nil,
          reasoning: ExOpenAI.Components.UpdateSessionReasoningParam.t() | nil,
          service_tier: (ExOpenAI.Components.ServiceTierParam.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:model) => String.t(),
              optional(:reasoning) => ExOpenAI.Components.UpdateSessionReasoningParam.input(),
              optional(:service_tier) => ExOpenAI.Components.ServiceTierParam.input() | nil
            }
  defstruct [:model, :reasoning, :service_tier]
end
