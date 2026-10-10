defmodule ExOpenAI.Components.WebhookAgentSessionActionRequired do
  use ExOpenAI.Jason

  @moduledoc """
  Sent when an agent session requires an action. Retrieve the session for action details.


  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the event was created.
    Format: `unixtime`

  * `:data` - **required** - `ExOpenAI.Components.AgentSessionActionRequiredPayloadResource.t()`

  * `:id` - **required** - `String.t()`
    The unique ID of the event.

  * `:object` - **required** - `:event`
    The object type. Always `event`.
    Allowed values: `"event"`

  * `:type` - **required** - `:"agent.session.action_required"`
    The event type. Always `agent.session.action_required`.
    Allowed values: `"agent.session.action_required"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          data: ExOpenAI.Components.AgentSessionActionRequiredPayloadResource.t(),
          id: String.t(),
          object: :event,
          type: :"agent.session.action_required"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:data) =>
                ExOpenAI.Components.AgentSessionActionRequiredPayloadResource.input(),
              required(:id) => String.t(),
              required(:object) => :event | String.t(),
              required(:type) => :"agent.session.action_required" | String.t()
            }
  defstruct [:created_at, :data, :id, :object, :type]
end
