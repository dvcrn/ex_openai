defmodule ExOpenAI.Components.WebhookAgentSessionCreated do
  use ExOpenAI.Jason

  @moduledoc """
  Sent when an agent session is created.


  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the event was created.
    Format: `unixtime`

  * `:data` - **required** - `ExOpenAI.Components.AgentSessionCreatedPayloadResource.t()`

  * `:id` - **required** - `String.t()`
    The unique ID of the event.

  * `:object` - **required** - `:event`
    The object type. Always `event`.
    Allowed values: `"event"`

  * `:type` - **required** - `:"agent.session.created"`
    The event type. Always `agent.session.created`.
    Allowed values: `"agent.session.created"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          data: ExOpenAI.Components.AgentSessionCreatedPayloadResource.t(),
          id: String.t(),
          object: :event,
          type: :"agent.session.created"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:data) => ExOpenAI.Components.AgentSessionCreatedPayloadResource.input(),
              required(:id) => String.t(),
              required(:object) => :event | String.t(),
              required(:type) => :"agent.session.created" | String.t()
            }
  defstruct [:created_at, :data, :id, :object, :type]
end
