defmodule ExOpenAI.Components.SessionResource do
  use ExOpenAI.Jason

  @moduledoc """
  A Managed Agents session.

  ## Fields

  * `:agent` - **required** - `ExOpenAI.Components.SessionAgentResource.t()`
    The agent running in the session.

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the session was created.
    Format: `int64`

  * `:environment` - **required** - `ExOpenAI.Components.EnvironmentResource.t()`
    The execution environment for the session.

  * `:error` - **required** - `String.t() | nil`
    The error that caused the session to fail, if any.
    Constraints: minLength: 0

  * `:id` - **required** - `String.t()`
    The ID of the session.
    Constraints: minLength: 0

  * `:last_active_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the session was last active.
    Format: `int64`

  * `:metadata` - **required** - `map()`
    Custom string key-value pairs attached to the session.

  * `:object` - **required** - `:"agent.session"`
    The object type. Always `agent.session`.
    Allowed values: `"agent.session"`
    Default: `"agent.session"`

  * `:required_actions` - **required** - `list(ExOpenAI.Components.SessionRequiredActionResource.t())`
    Actions that must be completed before the session can continue.
    Constraints: minItems: 0, maxItems: 2000

  * `:spend_control` - **optional** - `ExOpenAI.Components.SessionSpendControlResource.t()`
    Configured spending limit and best-effort consumption, in USD cents. Unlimited sessions omit this object.

  * `:status` - **required** - `ExOpenAI.Components.SessionStatusResource.t()`
    The current status of the session.

  * `:usage` - **required** - `ExOpenAI.Components.TokenUsageResource.t() | nil`
    Best-effort token usage for the session, or null if unknown. Recorded usage may change.

  * `:vault_ids` - **required** - `list(String.t())`
    The IDs of vaults made available to the session.
    Constraints: minItems: 0, maxItems: 2000
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: ExOpenAI.Components.SessionAgentResource.t(),
          created_at: integer(),
          environment: ExOpenAI.Components.EnvironmentResource.t(),
          error: String.t() | nil,
          id: String.t(),
          last_active_at: integer(),
          metadata: map(),
          object: :"agent.session",
          required_actions: list(ExOpenAI.Components.SessionRequiredActionResource.t()),
          spend_control: ExOpenAI.Components.SessionSpendControlResource.t() | nil,
          status: ExOpenAI.Components.SessionStatusResource.t(),
          usage: ExOpenAI.Components.TokenUsageResource.t() | nil,
          vault_ids: list(String.t())
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:agent) => ExOpenAI.Components.SessionAgentResource.input(),
              required(:created_at) => integer(),
              required(:environment) => ExOpenAI.Components.EnvironmentResource.input(),
              required(:error) => String.t() | nil,
              required(:id) => String.t(),
              required(:last_active_at) => integer(),
              required(:metadata) => map(),
              required(:object) => :"agent.session" | String.t(),
              required(:required_actions) =>
                list(ExOpenAI.Components.SessionRequiredActionResource.input()),
              optional(:spend_control) => ExOpenAI.Components.SessionSpendControlResource.input(),
              required(:status) => ExOpenAI.Components.SessionStatusResource.input(),
              required(:usage) => ExOpenAI.Components.TokenUsageResource.input() | nil,
              required(:vault_ids) => list(String.t())
            }
  defstruct [
    :agent,
    :created_at,
    :environment,
    :error,
    :id,
    :last_active_at,
    :metadata,
    :object,
    :required_actions,
    :spend_control,
    :status,
    :usage,
    :vault_ids
  ]
end
