defmodule ExOpenAI.Components.LiveResponseEvent do
  use ExOpenAI.Jason

  @moduledoc """
  A streaming Responses API event from a backend delegated to by the Live session. Use the outer delegation_id to associate the nested stream with its Live delegation.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:delegation_id` - **optional** - `String.t() | nil`

  * `:event` - **required** - `map()`
    The nested Responses streaming event. Dispatch on its type field. Response lifecycle snapshots omit input and clear instructions, tools, and output to keep messages small; consume granular output events for the generated content.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:type` - **required** - `:"response.event"`
    The event type, always `response.event`.
    Allowed values: `"response.event"`
    Default: `"response.event"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          delegation_id: (String.t() | nil) | nil,
          event: map(),
          event_id: String.t(),
          type: :"response.event"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              optional(:delegation_id) => String.t() | nil,
              required(:event) => map(),
              required(:event_id) => String.t(),
              required(:type) => :"response.event" | String.t()
            }
  defstruct [:client_event_id, :delegation_id, :event, :event_id, :type]
end
