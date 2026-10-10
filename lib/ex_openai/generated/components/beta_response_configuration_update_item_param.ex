defmodule ExOpenAI.Components.BetaResponseConfigurationUpdateItemParam do
  use ExOpenAI.Jason

  @moduledoc """
  An update to the conversation's response configuration. The configuration
  remains in effect for subsequent responses until it is replaced by another
  configuration update.


  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.Beta_AgentTagParam.t() | nil`

  * `:id` - **optional** - `String.t() | nil`

  * `:reasoning` - **optional** - `%{optional(:effort) => ExOpenAI.Components.BetaReasoningEffort.t()}`
    Updates to reasoning configuration. Only effort is supported.

  * `:type` - **required** - `:configuration_update`
    The item type. Always `configuration_update`.
    Allowed values: `"configuration_update"`
    Default: `"configuration_update"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: (ExOpenAI.Components.Beta_AgentTagParam.t() | nil) | nil,
          id: (String.t() | nil) | nil,
          reasoning: %{optional(:effort) => ExOpenAI.Components.BetaReasoningEffort.t()} | nil,
          type: :configuration_update
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.Beta_AgentTagParam.input() | nil,
              optional(:id) => String.t() | nil,
              optional(:reasoning) => %{
                optional(:effort) => ExOpenAI.Components.BetaReasoningEffort.input()
              },
              required(:type) => :configuration_update | String.t()
            }
  defstruct [:agent, :id, :reasoning, :type]
end
