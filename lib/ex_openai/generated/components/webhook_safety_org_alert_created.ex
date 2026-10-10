defmodule ExOpenAI.Components.WebhookSafetyOrgAlertCreated do
  use ExOpenAI.Jason

  @moduledoc """
  Sent when an approved safety alert is available for an enterprise workspace.

  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp in seconds when the event was created.
    Format: `unixtime`

  * `:data` - **required** - `%{required(:id) => String.t()}`

  * `:id` - **required** - `String.t()`
    The unique ID of the webhook event.

  * `:object` - **required** - `:event`
    Always `event`.
    Allowed values: `"event"`

  * `:type` - **required** - `:"safety.org_alert.created"`
    Always `safety.org_alert.created`.
    Allowed values: `"safety.org_alert.created"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          data: %{required(:id) => String.t()},
          id: String.t(),
          object: :event,
          type: :"safety.org_alert.created"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:data) => %{required(:id) => String.t()},
              required(:id) => String.t(),
              required(:object) => :event | String.t(),
              required(:type) => :"safety.org_alert.created" | String.t()
            }
  defstruct [:created_at, :data, :id, :object, :type]
end
