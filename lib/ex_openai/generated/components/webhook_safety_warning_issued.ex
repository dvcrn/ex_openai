defmodule ExOpenAI.Components.WebhookSafetyWarningIssued do
  use ExOpenAI.Jason

  @moduledoc """
  Sent when a warning is issued for a safety identifier in your organization.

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

  * `:type` - **required** - `:"safety.warning_issued"`
    Always `safety.warning_issued`.
    Allowed values: `"safety.warning_issued"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          data: %{required(:id) => String.t()},
          id: String.t(),
          object: :event,
          type: :"safety.warning_issued"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:data) => %{required(:id) => String.t()},
              required(:id) => String.t(),
              required(:object) => :event | String.t(),
              required(:type) => :"safety.warning_issued" | String.t()
            }
  defstruct [:created_at, :data, :id, :object, :type]
end
