defmodule ExOpenAI.Components.CreateAgentParams do
  use ExOpenAI.Jason

  @moduledoc """
  Parameters for creating a reusable agent.

  ## Fields

  * `:instructions` - **optional** - `String.t() | nil`
    Additional instructions appended to the agent's default base instructions. Omit or set to null to add no custom instructions.
    Constraints: minLength: 0, maxLength: 1048576

  * `:metadata` - **optional** - `map() | nil`
    Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters. Omission or null defaults to an empty map.

  * `:model` - **required** - `String.t()`
    The model to use for the agent. The requested model name is preserved.
    Constraints: minLength: 0, maxLength: 1048576

  * `:multi_agent` - **optional** - `ExOpenAI.Components.MultiAgentConfigCurrentParam.t() | nil`
    Configuration for creating and coordinating subagents. Subagent tools are disabled by default.

  * `:name` - **optional** - `String.t() | nil`
    A human-readable name for the agent. Omission or null leaves the agent unnamed.
    Constraints: minLength: 0, maxLength: 128

  * `:reasoning` - **optional** - `ExOpenAI.Components.ReasoningParam.t() | nil`
    Configuration for model reasoning. Omission uses the model's default effort.

  * `:service_tier` - **optional** - `ExOpenAI.Components.ServiceTierParam.t() | nil`
    The service tier used for model requests. Defaults to `auto`.

  * `:text` - **optional** - `ExOpenAI.Components.TextParam.t() | nil`
    Configuration for generated text. Defaults to the `text` format and medium verbosity.

  * `:tools` - **optional** - `list(ExOpenAI.Components.PersistedAgentToolConfigParam.t()) | nil`
    Tools available to the agent. Defaults to an empty list. The tool list must fit within 3 MiB (3,145,728 bytes) of compact UTF-8 JSON.
    Constraints: minItems: 0, maxItems: 2000
  """
  @type t() :: %{
          __struct__: __MODULE__,
          instructions: String.t() | nil,
          metadata: map() | nil,
          model: String.t(),
          multi_agent: (ExOpenAI.Components.MultiAgentConfigCurrentParam.t() | nil) | nil,
          name: String.t() | nil,
          reasoning: (ExOpenAI.Components.ReasoningParam.t() | nil) | nil,
          service_tier: (ExOpenAI.Components.ServiceTierParam.t() | nil) | nil,
          text: (ExOpenAI.Components.TextParam.t() | nil) | nil,
          tools: list(ExOpenAI.Components.PersistedAgentToolConfigParam.t()) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:instructions) => String.t() | nil,
              optional(:metadata) => map() | nil,
              required(:model) => String.t(),
              optional(:multi_agent) =>
                ExOpenAI.Components.MultiAgentConfigCurrentParam.input() | nil,
              optional(:name) => String.t() | nil,
              optional(:reasoning) => ExOpenAI.Components.ReasoningParam.input() | nil,
              optional(:service_tier) => ExOpenAI.Components.ServiceTierParam.input() | nil,
              optional(:text) => ExOpenAI.Components.TextParam.input() | nil,
              optional(:tools) =>
                list(ExOpenAI.Components.PersistedAgentToolConfigParam.input()) | nil
            }
  defstruct [
    :instructions,
    :metadata,
    :model,
    :multi_agent,
    :name,
    :reasoning,
    :service_tier,
    :text,
    :tools
  ]
end
