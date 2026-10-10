defmodule ExOpenAI.Components.LiveCommentaryAppendParam do
  use ExOpenAI.Jason

  @moduledoc """
  Provide context the Live model can communicate to the user, optionally for an existing client delegation.

  ## Fields

  * `:content` - **required** - `String.t()`
    Speakable context for the Live model, limited to 500 tokens. Use this for a result the model should communicate; use session.thinking.append for silent context.

  * `:delegation_id` - **required** - `String.t() | nil`

  * `:event_id` - **optional** - `String.t() | nil`

  * `:type` - **required** - `:"session.commentary.append"`
    The Live client event type. Always `session.commentary.append`.
    Allowed values: `"session.commentary.append"`
    Default: `"session.commentary.append"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content: String.t(),
          delegation_id: String.t() | nil,
          event_id: (String.t() | nil) | nil,
          type: :"session.commentary.append"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) => String.t(),
              required(:delegation_id) => String.t() | nil,
              optional(:event_id) => String.t() | nil,
              required(:type) => :"session.commentary.append" | String.t()
            }
  defstruct [:content, :delegation_id, :event_id, :type]
end
