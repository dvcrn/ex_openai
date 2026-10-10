defmodule ExOpenAI.Components.LiveSessionClosed do
  use ExOpenAI.Jason

  @moduledoc """
  Returned after the Live session finishes finalizing, with the close reason, final session snapshot, and cumulative audio usage. A connection closing without this event does not confirm successful finalization.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:reason` - **required** - `:close_requested | :expired | :content | :remote_hangup | :connection_lost`
    Why the Live session ended: `close_requested` for an application close or hangup request, `expired` for the session duration limit, `content` for a safety filter, `remote_hangup` for a graceful remote disconnect, or `connection_lost` for an unexpected primary or upstream disconnection.

  * `:session` - **required** - `ExOpenAI.Components.LiveSessionResourceParam.t()`

  * `:type` - **required** - `:"session.closed"`
    The event type, always `session.closed`.
    Allowed values: `"session.closed"`
    Default: `"session.closed"`

  * `:usage` - **required** - `ExOpenAI.Components.LiveSessionUsage.t()`
    The final cumulative Live audio usage after session finalization.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          event_id: String.t(),
          reason:
            (((:close_requested | :expired) | :content) | :remote_hangup) | :connection_lost,
          session: ExOpenAI.Components.LiveSessionResourceParam.t(),
          type: :"session.closed",
          usage: ExOpenAI.Components.LiveSessionUsage.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:event_id) => String.t(),
              required(:reason) =>
                ((((:close_requested | String.t()) | :expired | String.t())
                  | :content
                  | String.t())
                 | :remote_hangup
                 | String.t())
                | :connection_lost
                | String.t(),
              required(:session) => ExOpenAI.Components.LiveSessionResourceParam.input(),
              required(:type) => :"session.closed" | String.t(),
              required(:usage) => ExOpenAI.Components.LiveSessionUsage.input()
            }
  defstruct [:client_event_id, :event_id, :reason, :session, :type, :usage]
end
