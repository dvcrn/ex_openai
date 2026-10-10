defmodule ExOpenAI.Components.LiveErrorEvent do
  use ExOpenAI.Jason

  @moduledoc """
  Reports an error in the Live session, such as an invalid client command. Use error.client_event_id, when present, to identify the command that caused the error.

  ## Fields

  * `:client_event_id` - **optional** - `String.t()`
    The event_id of the client command associated with this server event, when supplied.

  * `:error` - **required** - `ExOpenAI.Components.LiveLiveError.t()`
    Details of the Live error and the client command that caused it, when known.

  * `:event_id` - **required** - `String.t()`
    The unique ID of the Live server event.

  * `:type` - **required** - `:error`
    The event type, always `error`.
    Allowed values: `"error"`
    Default: `"error"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          client_event_id: String.t() | nil,
          error: ExOpenAI.Components.LiveLiveError.t(),
          event_id: String.t(),
          type: :error
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:client_event_id) => String.t(),
              required(:error) => ExOpenAI.Components.LiveLiveError.input(),
              required(:event_id) => String.t(),
              required(:type) => :error | String.t()
            }
  defstruct [:client_event_id, :error, :event_id, :type]
end
