defmodule ExOpenAI.Components.WebhookAgentSessionEnvelope do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema WebhookAgentSessionEnvelope.

  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the event was created.
    Format: `unixtime`

  * `:id` - **required** - `String.t()`
    The unique ID of the event.

  * `:object` - **required** - `:event`
    The object type. Always `event`.
    Allowed values: `"event"`
  """
  @type t() :: %{__struct__: __MODULE__, created_at: integer(), id: String.t(), object: :event}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:id) => String.t(),
              required(:object) => :event | String.t()
            }
  defstruct [:created_at, :id, :object]
end
