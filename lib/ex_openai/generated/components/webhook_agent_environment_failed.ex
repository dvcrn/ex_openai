defmodule ExOpenAI.Components.WebhookAgentEnvironmentFailed do
  use ExOpenAI.Jason

  @moduledoc """
  Sent when setup fails for a prewarmed OpenAI-hosted environment before it is attached to a session.


  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the event was created.
    Format: `unixtime`

  * `:data` - **required** - `ExOpenAI.Components.AgentEnvironmentEvent.t()`

  * `:id` - **required** - `String.t()`
    The unique ID of the event.

  * `:object` - **required** - `:event`
    The object type. Always `event`.
    Allowed values: `"event"`

  * `:type` - **required** - `:"agent.environment.failed"`
    The event type. Always `agent.environment.failed`.
    Allowed values: `"agent.environment.failed"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          data: ExOpenAI.Components.AgentEnvironmentEvent.t(),
          id: String.t(),
          object: :event,
          type: :"agent.environment.failed"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:data) => ExOpenAI.Components.AgentEnvironmentEvent.input(),
              required(:id) => String.t(),
              required(:object) => :event | String.t(),
              required(:type) => :"agent.environment.failed" | String.t()
            }
  defstruct [:created_at, :data, :id, :object, :type]
end
