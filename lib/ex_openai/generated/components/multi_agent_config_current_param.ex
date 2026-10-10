defmodule ExOpenAI.Components.MultiAgentConfigCurrentParam do
  use ExOpenAI.Jason

  @moduledoc """
  Explicit configuration for creating and coordinating subagents.

  ## Fields

  * `:enabled` - **required** - `boolean()`
    Whether subagent tools are enabled.

  * `:max_concurrent_subagents` - **optional** - `integer()`
    Maximum number of subagents that may run concurrently. Defaults to 6.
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
          | %{required(:enabled) => boolean(), optional(:max_concurrent_subagents) => integer()}
  defstruct [:enabled, :max_concurrent_subagents]
end
