defmodule ExOpenAI.Components.LiveSessionUpdateParam do
  use ExOpenAI.Jason

  @moduledoc """
  Update the delegation settings of an active Live session. The server acknowledges accepted changes with `session.updated`.

  ## Fields

  * `:event_id` - **optional** - `String.t() | nil`

  * `:session` - **required** - `ExOpenAI.Components.LiveSessionUpdateParams.t()`
    Sparse delegation updates. Omitted settings retain their values. The delegation type cannot change, including resetting Responses delegation to null or client. Model, frontend instructions, audio, and startup input are immutable.

  * `:type` - **required** - `:"session.update"`
    The Live client event type. Always `session.update`.
    Allowed values: `"session.update"`
    Default: `"session.update"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_id: (String.t() | nil) | nil,
          session: ExOpenAI.Components.LiveSessionUpdateParams.t(),
          type: :"session.update"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:event_id) => String.t() | nil,
              required(:session) => ExOpenAI.Components.LiveSessionUpdateParams.input(),
              required(:type) => :"session.update" | String.t()
            }
  defstruct [:event_id, :session, :type]
end
