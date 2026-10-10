defmodule ExOpenAI.Components.SessionInputParamAgentSessionInputCancel do
  use ExOpenAI.Jason

  @moduledoc """
  Cancels the session's active turn.

  ## Fields

  * `:type` - **required** - `:"agent.session.input.cancel"`
    The type of the object. Always `agent.session.input.cancel`.
    Allowed values: `"agent.session.input.cancel"`
    Default: `"agent.session.input.cancel"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :"agent.session.input.cancel"}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :"agent.session.input.cancel" | String.t()}
  defstruct [:type]
end
