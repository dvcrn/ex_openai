defmodule ExOpenAI.Components.LiveCallAcceptRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Accept an incoming SIP call with Live startup configuration.

  ## Fields

  * `:session` - **required** - `ExOpenAI.Components.LiveCallAcceptSession.t()`
    Model and startup configuration for the Live session that answers the incoming SIP call.
  """
  @type t() :: %{__struct__: __MODULE__, session: ExOpenAI.Components.LiveCallAcceptSession.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:session) => ExOpenAI.Components.LiveCallAcceptSession.input()}
  defstruct [:session]
end
