defmodule ExOpenAI.Components.LiveSessionUsageUpdated do
  use ExOpenAI.Jason

  @moduledoc """
  Reports cumulative Live audio usage and, when available, the most recent context-window usage. Delegated Responses token usage is reported separately in response.event events.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:context_window` - **optional** - `ExOpenAI.Components.LiveContextWindowUsage.t()`
    The latest measured Live context-window usage. Omitted when the context limit is unknown.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:type` - **required** - `:"session.usage.updated"`
    The event type, always `session.usage.updated`.
    Allowed values: `"session.usage.updated"`
    Default: `"session.usage.updated"`

  * `:usage` - **required** - `ExOpenAI.Components.LiveSessionUsage.t()`
    The cumulative Live audio usage so far.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          context_window: ExOpenAI.Components.LiveContextWindowUsage.t() | nil,
          event_id: String.t(),
          type: :"session.usage.updated",
          usage: ExOpenAI.Components.LiveSessionUsage.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              optional(:context_window) => ExOpenAI.Components.LiveContextWindowUsage.input(),
              required(:event_id) => String.t(),
              required(:type) => :"session.usage.updated" | String.t(),
              required(:usage) => ExOpenAI.Components.LiveSessionUsage.input()
            }
  defstruct [:client_event_id, :context_window, :event_id, :type, :usage]
end
