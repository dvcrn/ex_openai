defmodule ExOpenAI.Components.SessionInputParamAgentSessionInputMessage do
  use ExOpenAI.Jason

  @moduledoc """
  Adds one or more user messages and starts a turn.

  ## Fields

  * `:input` - **required** - `list(ExOpenAI.Components.InputMessageParam.t())`
    The user messages to add to the session.
    Constraints: minItems: 0, maxItems: 16384

  * `:type` - **required** - `:"agent.session.input.message"`
    The type of the object. Always `agent.session.input.message`.
    Allowed values: `"agent.session.input.message"`
    Default: `"agent.session.input.message"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          input: list(ExOpenAI.Components.InputMessageParam.t()),
          type: :"agent.session.input.message"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:input) => list(ExOpenAI.Components.InputMessageParam.input()),
              required(:type) => :"agent.session.input.message" | String.t()
            }
  defstruct [:input, :type]
end
