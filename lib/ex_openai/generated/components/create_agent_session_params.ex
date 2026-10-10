defmodule ExOpenAI.Components.CreateAgentSessionParams do
  use ExOpenAI.Jason

  @moduledoc """
  Parameters for creating a Managed Agents session.

  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.SessionAgentConfigParam.t()`
    Agent configuration. With `agent_id`, supplied fields override the saved agent for this session. Without `agent_id`, `model` is required.

  * `:agent_id` - **optional** - `String.t()`
    The ID of a saved reusable agent. Omit `agent` to use its configuration unchanged.
    Constraints: minLength: 0, maxLength: 64

  * `:environment` - **required** - `ExOpenAI.Components.EnvironmentParam.t()`
    An inline execution environment or a reference to an environment template.

  * `:input` - **optional** - `ExOpenAI.Components.CreateSessionInputParam.t() | nil`
    Initial input to submit when the session is created. A string is shorthand for a single user message. Required when `environment.type` is `none`, or when `stream` is `true` for an environment that is not `self_hosted`; optional for self-hosted and non-streaming execution environments.

  * `:metadata` - **optional** - `map() | nil`
    Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters. Omission or null defaults to an empty map.

  * `:spend_control` - **optional** - `ExOpenAI.Components.SessionSpendControlParam.t() | nil`
    Optional spending limit in USD cents. Omission or null creates an unlimited session.

  * `:stream` - **optional** - `boolean()`
    Whether to stream session events as server-sent events. Defaults to `false`.
    Default: `false`

  * `:vault_ids` - **optional** - `list(String.t()) | nil`
    The IDs of vaults made available to the session.
    Constraints: minItems: 0, maxItems: 16384
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: ExOpenAI.Components.SessionAgentConfigParam.t() | nil,
          agent_id: String.t() | nil,
          environment: ExOpenAI.Components.EnvironmentParam.t(),
          input: (ExOpenAI.Components.CreateSessionInputParam.t() | nil) | nil,
          metadata: map() | nil,
          spend_control: (ExOpenAI.Components.SessionSpendControlParam.t() | nil) | nil,
          stream: boolean() | nil,
          vault_ids: list(String.t()) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.SessionAgentConfigParam.input(),
              optional(:agent_id) => String.t(),
              required(:environment) => ExOpenAI.Components.EnvironmentParam.input(),
              optional(:input) => ExOpenAI.Components.CreateSessionInputParam.input() | nil,
              optional(:metadata) => map() | nil,
              optional(:spend_control) =>
                ExOpenAI.Components.SessionSpendControlParam.input() | nil,
              optional(:stream) => boolean(),
              optional(:vault_ids) => list(String.t()) | nil
            }
  defstruct [
    :agent,
    :agent_id,
    :environment,
    :input,
    :metadata,
    :spend_control,
    :stream,
    :vault_ids
  ]
end
