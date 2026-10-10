defmodule ExOpenAI.Components.LiveDelegationCreated do
  use ExOpenAI.Jason

  @moduledoc """
  Returned when the Live model delegates work to your application or a Responses backend. Contains delegation metadata and the position on the session timeline where the work was delegated.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:delegation` - **required** - `ExOpenAI.Components.LiveDelegationItem.t()`
    The delegated work identifier and destination. This object contains metadata, not the task text.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:offset_ms` - **required** - `integer()`
    The position on the Live session timeline where the delegation was created, in milliseconds from the beginning of the session.

  * `:type` - **required** - `:"session.delegation.created"`
    The event type, always `session.delegation.created`.
    Allowed values: `"session.delegation.created"`
    Default: `"session.delegation.created"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          delegation: ExOpenAI.Components.LiveDelegationItem.t(),
          event_id: String.t(),
          offset_ms: integer(),
          type: :"session.delegation.created"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:delegation) => ExOpenAI.Components.LiveDelegationItem.input(),
              required(:event_id) => String.t(),
              required(:offset_ms) => integer(),
              required(:type) => :"session.delegation.created" | String.t()
            }
  defstruct [:client_event_id, :delegation, :event_id, :offset_ms, :type]
end
