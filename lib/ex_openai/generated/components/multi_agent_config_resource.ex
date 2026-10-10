defmodule ExOpenAI.Components.MultiAgentConfigResource do
  use ExOpenAI.Jason

  @moduledoc """
  The resolved configuration for creating and coordinating subagents.

  ## Fields

  * `:enabled` - **required** - `boolean()`
    Whether subagent tools are enabled. Defaults to false.

  * `:max_concurrent_subagents` - **required** - `integer() | nil`
    Maximum number of subagents that may run concurrently, or null when disabled. Defaults to 6 when enabled.
    Format: `int64`
    Constraints: minimum: 1, maximum: 4294967295
  """
  @type t() :: %{
          __struct__: __MODULE__,
          enabled: boolean(),
          max_concurrent_subagents: integer() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:enabled) => boolean(),
              required(:max_concurrent_subagents) => integer() | nil
            }
  defstruct [:enabled, :max_concurrent_subagents]
end
