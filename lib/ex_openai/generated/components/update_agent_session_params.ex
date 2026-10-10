defmodule ExOpenAI.Components.UpdateAgentSessionParams do
  use ExOpenAI.Jason

  @moduledoc """
  Fields to update on an existing session.

  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.UpdateSessionAgentParam.t()`
    Model settings for subsequent turns. Omitted fields stay unchanged.

  * `:metadata` - **optional** - `map() | nil`
    Replaces all metadata. Omit to leave unchanged, or pass null or {} to clear it. Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters.

  * `:spend_control` - **optional** - `ExOpenAI.Components.SessionSpendControlParam.t() | nil`
    Omit to retain the limit; null or a null limit removes it without resetting spend.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: ExOpenAI.Components.UpdateSessionAgentParam.t() | nil,
          metadata: map() | nil,
          spend_control: (ExOpenAI.Components.SessionSpendControlParam.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.UpdateSessionAgentParam.input(),
              optional(:metadata) => map() | nil,
              optional(:spend_control) =>
                ExOpenAI.Components.SessionSpendControlParam.input() | nil
            }
  defstruct [:agent, :metadata, :spend_control]
end
