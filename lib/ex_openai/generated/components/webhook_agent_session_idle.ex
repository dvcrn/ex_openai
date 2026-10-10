defmodule ExOpenAI.Components.WebhookAgentSessionIdle do
  use ExOpenAI.Jason

  @moduledoc """
  Sent when an agent session becomes idle.


  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the event was created.
    Format: `unixtime`

  * `:data` - **required** - `ExOpenAI.Components.AgentSessionEnvironmentPayloadResource.t()`

  * `:id` - **required** - `String.t()`
    The unique ID of the event.

  * `:object` - **required** - `:event`
    The object type. Always `event`.
    Allowed values: `"event"`

  * `:type` - **required** - `:"agent.session.idle"`
    The event type. Always `agent.session.idle`.
    Allowed values: `"agent.session.idle"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          data: ExOpenAI.Components.AgentSessionEnvironmentPayloadResource.t(),
          id: String.t(),
          object: :event,
          type: :"agent.session.idle"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:data) =>
                ExOpenAI.Components.AgentSessionEnvironmentPayloadResource.input(),
              required(:id) => String.t(),
              required(:object) => :event | String.t(),
              required(:type) => :"agent.session.idle" | String.t()
            }
  defstruct [:created_at, :data, :id, :object, :type]
end
