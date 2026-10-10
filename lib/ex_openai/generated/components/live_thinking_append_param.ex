defmodule ExOpenAI.Components.LiveThinkingAppendParam do
  use ExOpenAI.Jason

  @moduledoc """
  Provide silent reasoning or progress context to the Live model, optionally for an existing client delegation.

  ## Fields

  * `:content` - **required** - `String.t()`
    Silent reasoning or progress context, limited to 500 tokens. It does not directly request speech, but can influence later speech and is not a secrecy boundary.

  * `:delegation_id` - **required** - `String.t() | nil`

  * `:event_id` - **optional** - `String.t() | nil`

  * `:type` - **required** - `:"session.thinking.append"`
    The Live client event type. Always `session.thinking.append`.
    Allowed values: `"session.thinking.append"`
    Default: `"session.thinking.append"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          content: String.t(),
          delegation_id: String.t() | nil,
          event_id: (String.t() | nil) | nil,
          type: :"session.thinking.append"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:content) => String.t(),
              required(:delegation_id) => String.t() | nil,
              optional(:event_id) => String.t() | nil,
              required(:type) => :"session.thinking.append" | String.t()
            }
  defstruct [:content, :delegation_id, :event_id, :type]
end
