defmodule ExOpenAI.Components.LiveInstructionsAppendParam do
  use ExOpenAI.Jason

  @moduledoc """
  Append instructions to the Live conversation while it is running, optionally associating them with an existing client delegation.

  ## Fields

  * `:content` - **required** - `String.t()`
    Instruction text to append, limited to 500 tokens. This is a plain string, not an array of content parts.

  * `:delegation_id` - **required** - `String.t() | nil`

  * `:event_id` - **optional** - `String.t() | nil`

  * `:type` - **required** - `:"session.instructions.append"`
    The Live client event type. Always `session.instructions.append`.
    Allowed values: `"session.instructions.append"`
    Default: `"session.instructions.append"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content: String.t(),
          delegation_id: String.t() | nil,
          event_id: (String.t() | nil) | nil,
          type: :"session.instructions.append"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) => String.t(),
              required(:delegation_id) => String.t() | nil,
              optional(:event_id) => String.t() | nil,
              required(:type) => :"session.instructions.append" | String.t()
            }
  defstruct [:content, :delegation_id, :event_id, :type]
end
