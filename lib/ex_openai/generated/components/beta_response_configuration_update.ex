defmodule ExOpenAI.Components.BetaResponseConfigurationUpdate do
  use ExOpenAI.Jason

  @moduledoc """
  A configuration update that applies to subsequent responses until it is
  replaced by another configuration update.


  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.BetaAgentTag.t()`
    The agent that produced this item.

  * `:id` - **required** - `String.t()`
    The unique ID of the configuration update item.

  * `:reasoning` - **optional** - `%{optional(:effort) => ExOpenAI.Components.BetaReasoningEffort.t()}`
    The reasoning configuration applied by this update.

  * `:type` - **required** - `:configuration_update`
    The item type. Always `configuration_update`.
    Allowed values: `"configuration_update"`
    Default: `"configuration_update"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: ExOpenAI.Components.BetaAgentTag.t() | nil,
          id: String.t(),
          reasoning: %{optional(:effort) => ExOpenAI.Components.BetaReasoningEffort.t()} | nil,
          type: :configuration_update
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.BetaAgentTag.input(),
              required(:id) => String.t(),
              optional(:reasoning) => %{
                optional(:effort) => ExOpenAI.Components.BetaReasoningEffort.input()
              },
              required(:type) => :configuration_update | String.t()
            }
  defstruct [:agent, :id, :reasoning, :type]
end
